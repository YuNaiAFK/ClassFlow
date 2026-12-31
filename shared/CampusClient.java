package com.hltz.classreminder;

import java.io.*;
import java.net.*;
import java.util.*;
import java.util.regex.*;
import static java.nio.charset.StandardCharsets.UTF_8;

// One immutable school per sync/query, including redirects and follow-up requests.
public class CampusClient {
    static final String HSTC_HOME="https://jwgl.hstc.edu.cn/";
    public static final class TableLogin extends IOException {
        public final String home;
        TableLogin(URL site){super("请在校方网页完成乘方教务登录");home=site.toString();}
    }
    static boolean isTablePortal(String html){
        org.jsoup.nodes.Document doc=org.jsoup.Jsoup.parse(html);
        return doc.text().matches("(?s).*乘方(?:科技|教学|教务|软件).*")||
            !doc.select("a[href*=entss.cn],script[src*=entss.cn]").isEmpty();
    }
    public static final class VerificationRequired extends IOException {
        VerificationRequired(){super("请在华立教务网页完成登录验证");}
    }
    // Static HTML cannot tell us which optional controls JavaScript will enable.
    // Only a mandatory control or an explicit server prompt starts interactive login.
    private static final Pattern PROMPT=Pattern.compile(
        "^(?:提示[:：]?|登录失败[，,:：]?)?(?:(?:请|需要|必须|请先|请重新)(?:输入|填写|完成)(?:正确的|图形|图片)?验证码|(?:登录)?(?:需要|必须提供)验证码|验证码(?:输入)?(?:有误|错误|不正确|不能为空|为空|无效|已失效|已过期|校验失败|验证失败))(?:[，,。!！:：].*)?$");
    private static org.jsoup.nodes.Document loginPage(String html){
        org.jsoup.nodes.Document doc=org.jsoup.Jsoup.parse(html);
        doc.select("script,style,noscript,template,head,[hidden],[aria-hidden=true],.hidden,.d-none,.hide").remove();
        for(org.jsoup.nodes.Element e:doc.select("[style]")){
            String style=e.attr("style").toLowerCase(Locale.ROOT).replaceAll("\\s+","");
            if(style.contains("display:none")||style.contains("visibility:hidden"))e.remove();
        }
        return doc;
    }
    private static boolean required(org.jsoup.nodes.Document doc){
        for(org.jsoup.nodes.Element field:doc.select("input[required],input[aria-required=true]")){
            if(field.hasAttr("disabled")||field.hasAttr("readonly")||field.closest("fieldset[disabled]")!=null)continue;
            if(!field.attr("type").matches("(?i)(text|number|tel|search)?"))continue;
            if(field.id().matches("(?i)randomcode|captcha|verifycode")||
               field.attr("name").matches("(?i)randomcode|captcha|verifycode")||
               field.attr("placeholder").contains("验证码"))return true;
        }
        return false;
    }
    public static void checkHuali(String html,boolean submitted)throws IOException{
        org.jsoup.nodes.Document doc=loginPage(html);
        String text=doc.text().replaceAll("\\s+","");
        if(submitted&&(text.contains("密码错误")||text.contains("密码不正确")))
            throw new IOException("校方提示账号或密码错误");
        if(required(doc)||PROMPT.matcher(text).matches())throw new VerificationRequired();
        if(submitted){
            for(org.jsoup.nodes.Element e:doc.select("[role=alert],.error,.error-msg,#error,#errorinfo,#showMsg,#msg,span,p,div")){
                if(PROMPT.matcher(e.ownText().replaceAll("\\s+","")).matches())throw new VerificationRequired();
            }
            if(!doc.select("input[name=userPassword],input#userPassword,input[type=password]").isEmpty())
                throw new IOException("校方未完成登录，请检查账号或稍后重试");
        }
    }
    private final int school;
    private final java.util.function.Function<byte[],String> encode;
    public static final int NEPU=3, HFZY=4;
    public static final String WEBVPN="https://jwgl.webvpn.nepu.edu.cn/";
    static final int CUSTOM=5;
    static final String GUIDE="输入教务网址后自动识别校内 WebVPN。也可手动指定 WebVPN 入口。请在校方网页完成验证，登录后自动同步课表和成绩。";
    static String address(String input){
        String value=input.trim();
        if(!value.contains("://"))value="https://"+value;
        URI uri=URI.create(value);
        String host=uri.getHost();
        int port=uri.getPort();
        if(!"https".equalsIgnoreCase(uri.getScheme())||host==null||!host.contains(".")||host.endsWith(".")
                ||uri.getRawUserInfo()!=null||port==0||port>65535||uri.getRawQuery()!=null||uri.getRawFragment()!=null
                ||uri.getRawPath().contains(";")||value.length()>2048)throw new IllegalArgumentException();
        return "https://"+host.toLowerCase(Locale.ROOT)+(port==-1||port==443?"":":"+port)
                +(uri.getRawPath().isEmpty()?"/":uri.getRawPath());
    }
    static String origin(String home){return "https://"+URI.create(home).getRawAuthority();}
    static boolean sameSite(String home,String url){
        try{
            URI target=URI.create(url);
            return target.getRawUserInfo()==null&&"https".equals(target.getScheme())
                &&origin(home).equalsIgnoreCase("https://"+target.getRawAuthority());
        }catch(IllegalArgumentException e){return false;}
    }
    // Cross-origin redirects are limited to campus gateways, never a general suffix match.
    static boolean gateway(String site,String vpn,String url){
        if(sameSite(site,url)||!vpn.isEmpty()&&sameSite(vpn,url))return true;
        try{
            URI u=URI.create(url);
            if(!"https".equals(u.getScheme())||u.getRawUserInfo()!=null||u.getHost()==null||
                !(u.getPort()==-1||u.getPort()==443||u.getPort()==10443))return false;
            String host=u.getHost().toLowerCase(Locale.ROOT);
            for(String entry:new String[]{site,vpn}){
                if(entry.isEmpty())continue;
                String[] parts=URI.create(entry).getHost().split("\\.");
                int n=parts.length;
                if(n<3||!parts[n-2].equals("edu")||!parts[n-1].equals("cn"))continue;
                String suffix="."+parts[n-3]+".edu.cn";
                if(host.endsWith(suffix)&&host.substring(0,host.length()-suffix.length())
                    .matches("([a-z0-9-]+\\.)*(webvpn[0-9]*|vpn[0-9]*|sso|cas|auth|authserver|ids|idp)"))return true;
            }
        }catch(IllegalArgumentException ignored){}
        return false;
    }
    public static boolean isWeb(int school){return school==1||school==NEPU||school==HFZY||school==CUSTOM;}
    public static String portal(int school){
        switch(school){
            case 1:return "https://hscas.hstc.edu.cn/cas/login";
            case NEPU:return WEBVPN;
            case HFZY:return "https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index";
            default:throw new IllegalArgumentException("该学校未配置 WebVPN");
        }
    }
    static final String HSTC_HINT="先登录智慧韩园，再进入教务系统。校外访问受限时将尝试 WebVPN。登录后自动同步课表和各学期成绩。";
    public static final String WEBVPN_HINT="请先登录 WebVPN，再登录教务系统。若未跳转，请点开教务入口。完成后自动同步课表和成绩。";
    private static final String HUALI="https://www.hltz.net/hlzy_jsxsd";
    static final String DONGHUA="http://10.10.0.122/jsxsd";
    private final URL entry;
    private URL secureHome;
    private final CookieManager cookies=new CookieManager(null,CookiePolicy.ACCEPT_ORIGINAL_SERVER);
    private String base;
    private URL page;
    CampusClient(int school,java.util.function.Function<byte[],String> encode){
        this.school=school;
        this.encode=encode;
        try{
            switch(school){
                case 0:entry=new URL(HUALI+"/framework/xsMainV.htmlx");break;
                case 1:throw new IllegalArgumentException("请使用智慧韩园统一认证");
                case 2:entry=new URL(DONGHUA);break;
                default:throw new IllegalArgumentException("未知学校");
            }
        }catch(MalformedURLException e){throw new AssertionError(e);}
    }
    static void check(URL home,URL target)throws IOException{
        if(!"https".equals(target.getProtocol()) || !home.getHost().equalsIgnoreCase(target.getHost())
            || target.getUserInfo()!=null || (target.getPort()!=-1 && target.getPort()!=443))
            throw new IOException("教务系统要求切换登录站点，已停止请求");
    }
    static String loginBase(URL home,URL page,String html)throws IOException{
        check(home,page);
        Matcher forms=Pattern.compile("(?is)<form\\b([^>]*)>(.*?)</form>").matcher(html);
        while(forms.find()){
            Matcher action=Pattern.compile("(?i)\\saction\\s*=\\s*['\"]([^'\"]+)['\"]").matcher(forms.group(1));
            String fields=forms.group(2);
            if(!action.find() || !fields.contains("userAccount") || !fields.contains("userPassword")
                || !fields.contains("encoded"))continue;
            URL dest=new URL(page,action.group(1));
            check(home,dest);
            if(!dest.getFile().matches("/(?:jsxsd/)?xk/LoginToXk"))continue;
            if(fields.contains("验证码") || fields.contains("RANDOMCODE"))
                throw new IOException("学校要求验证码，暂不支持自动登录");
            return "https://"+home.getHost()+dest.getPath().replace("/xk/LoginToXk","");
        }
        throw new IOException("学校登录表单不兼容，未提交账号密码");
    }
    static URL campusRedirect(URL from,String location)throws IOException{
        URL next=new URL(from,location);
        if("https".equals(next.getProtocol())){
            URL allowed=new URL("jwc.gzdhxy.com".equalsIgnoreCase(next.getHost())
                ?"https://jwc.gzdhxy.com/":"https://10.10.0.122/");
            check(allowed,next);
            return next;
        }
        if(!"http".equals(next.getProtocol()) || !"10.10.0.122".equals(next.getAuthority())
            || !next.getPath().startsWith("/jsxsd/"))
            throw new IOException("东华教务跳转地址异常，未提交密码");
        return next;
    }
    // Public landing page only. Never use HTTP responses as login forms.
    private URL campusLogin()throws IOException{
        URL url=entry;
        for(int hop=0;hop<5;hop++){
            HttpURLConnection c=(HttpURLConnection)url.openConnection();
            try{
                c.setInstanceFollowRedirects(false);
                c.setConnectTimeout(8000);c.setReadTimeout(10000);c.setUseCaches(false);
                int code=c.getResponseCode();
                String location=c.getHeaderField("Location");
                if(code>=400&&code<=599)throw new Feedback.PageFailure(Feedback.PageFailure.DIRECT,code);
                if(code==200)throw new IOException("东华入口未跳转到 HTTPS 登录页，未提交密码");
                if(code<300 || code>=400 || location==null)
                    throw new IOException("东华教务返回 HTTP "+code+"，请确认已连接校园网");
                url=campusRedirect(url,location);
                if("https".equals(url.getProtocol()))return url;
            }finally{c.disconnect();}
        }
        throw new IOException("东华入口多次跳转，未提交密码");
    }
    private String request(URL url,String body,URL ref)throws IOException{
        for(int hop=0;hop<6;hop++){
            check(secureHome,url);
            HttpURLConnection c=(HttpURLConnection)url.openConnection();
            try{
                c.setInstanceFollowRedirects(false);
                c.setConnectTimeout(10000);c.setReadTimeout(15000);c.setUseCaches(false);
                URI uri=url.toURI();
                for(Map.Entry<String,List<String>> header:cookies.get(uri,Collections.emptyMap()).entrySet())
                    for(String value:header.getValue())c.addRequestProperty(header.getKey(),value);
                if(ref!=null)c.setRequestProperty("Referer",ref.toString());
                if(body!=null){
                    c.setRequestMethod("POST");c.setDoOutput(true);
                    c.setRequestProperty("Content-Type","application/x-www-form-urlencoded");
                    if(url.getPath().endsWith("/cjcx_list"))c.setRequestProperty("X-Requested-With","XMLHttpRequest");
                    byte[] bytes=body.getBytes(UTF_8);
                    c.setFixedLengthStreamingMode(bytes.length);
                    try(OutputStream out=c.getOutputStream()){out.write(bytes);}
                }
                int code=c.getResponseCode();
                cookies.put(uri,c.getHeaderFields());
                if(code>=300 && code<400 && c.getHeaderField("Location")!=null){
                    url=new URL(url,c.getHeaderField("Location"));
                    body=null;ref=null;continue;
                }
                if(code>=400&&code<=599)throw new Feedback.PageFailure(Feedback.PageFailure.DIRECT,code);
                if(code!=200)throw new IOException("教务系统返回 HTTP "+code);
                page=url;
                try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                    byte[] buf=new byte[8192];int n;
                    while((n=in.read(buf))!=-1)out.write(buf,0,n);
                    return out.toString("UTF-8");
                }
            }catch(URISyntaxException e){throw new IOException("学校跳转地址无效");}
            finally{c.disconnect();}
        }
        throw new IOException("教务系统多次跳转，请稍后重试");
    }
    private static String enc(String value)throws IOException{return URLEncoder.encode(value,"UTF-8");}
    public String login(String user,String password)throws IOException{
        String html;
        try{
            secureHome=school==2?campusLogin():entry;
            html=request(secureHome,null,null);
        }
        catch(javax.net.ssl.SSLException | ConnectException | SocketTimeoutException | UnknownHostException e){
            int reason=e instanceof javax.net.ssl.SSLException?Feedback.PageFailure.TLS:
                e instanceof SocketTimeoutException?Feedback.PageFailure.TIMEOUT:
                e instanceof UnknownHostException?Feedback.PageFailure.DNS:Feedback.PageFailure.CONNECT;
            throw new Feedback.PageFailure(Feedback.PageFailure.DIRECT,reason);
        }
        if(isTablePortal(html)){
            check(secureHome,page);
            throw new TableLogin(secureHome);
        }
        // Huali uses a fixed context path, as in the Android LoginClient.
        // Never infer its credential destination from the returned HTML.
        if(school==0){
            check(entry,page);
            checkHuali(html,false);
            base=HUALI;
        }else{
            base=loginBase(secureHome,page,html);
        }
        String encoded=encode.apply(user.getBytes(UTF_8))+"%%%"+
            encode.apply(password.getBytes(UTF_8));
        String response=request(new URL(base+"/xk/LoginToXk"),
            "loginMethod=LoginToXk&userAccount="+enc(user)+"&userPassword=&encoded="+enc(encoded),page);
        if(school==0){checkHuali(response,true);return response;}
        if(response.contains("密码错误"))throw new IOException("校方提示账号或密码错误");
        if(response.contains("userPassword") || response.contains("验证码"))
            throw new IOException("校方未完成登录，可能需要额外验证");
        return response;
    }
    public String fetchMainNew()throws IOException{
        String main=request(new URL(base+"/framework/xsMainV_new.htmlx?t1=1"),null,page);
        if(ScheduleParser.extractWeeks(main).isEmpty())throw new IOException("未识别到校方学期周次，保留原课表");
        return main;
    }
    public String fetchKbHtml(String mode,String term,String date)throws IOException{
        if("classflow:table".equals(mode))throw new IOException("请通过网页登录同步整学期课表");
        String html=request(new URL(base+"/framework/mainV_index_loadkb.htmlx?rq="+enc(date)
            +"&sjmsValue="+enc(mode)+"&xnxqid="+enc(term)+"&xswk=false"),null,
            new URL(base+"/framework/xsMainV_new.htmlx?t1=1"));
        if(ScheduleParser.parseKbHtml(html).rows.isEmpty())throw new IOException("无法识别学校课表，保留原课表");
        return html;
    }
    public static Set<String> termOptions(String form){
        Set<String> terms=new LinkedHashSet<>();
        for(org.jsoup.nodes.Element option:org.jsoup.Jsoup.parse(form).select("select[name=kksj] option,select#kksj option")){
            String term=(option.hasAttr("value")?option.val():option.text()).trim();
            if(term.matches("20\\d\\d-20\\d\\d-[123]"))terms.add(term);
        }
        return terms;
    }
    interface ScoreQuery {String get(String term)throws IOException;}
    static String completeScores(Set<String> options,String aggregate,ScoreQuery query)throws IOException{
        if(options==null||options.isEmpty())return aggregate;
        List<Score> rows=ScoreParser.parse(aggregate);
        Set<String> missing=new LinkedHashSet<>(options);
        boolean unlabelled=false;
        for(Score row:rows){
            if(row.term.isEmpty())unlabelled=true;
            else if(!row.score.isEmpty()&&!row.score.matches("[-—]+"))missing.remove(row.term);
        }
        if(unlabelled){rows.clear();missing=new LinkedHashSet<>(options);}
        if(missing.isEmpty())return aggregate;
        for(String term:missing){
            String html=query.get(term);
            List<Score> more=ScoreParser.parse(html);
            if(more.isEmpty()&&!(html.contains("课程名称")&&html.contains("成绩"))
                    &&!Pattern.compile("暂无数据|没有数据|未查询到|没有符合").matcher(html).find())
                throw new IOException("未识别到学期成绩");
            for(Score score:more){
                if(!score.term.isEmpty()&&!term.equals(score.term))throw new IOException("未识别到对应学期成绩");
                score.term=term;rows.add(score);
            }
        }
        StringBuilder table=new StringBuilder("<table id='dataList'><tr><th>课程名称</th><th>课程性质</th><th>学分</th><th>成绩</th><th>考试类型</th><th>学期</th><th>绩点</th></tr>");
        for(Score row:rows){
            table.append("<tr>");
            for(String cell:new String[]{row.name,row.nature,row.credit,row.score,row.examType,row.term,row.gpa})
                table.append("<td>").append(org.jsoup.nodes.Entities.escape(cell)).append("</td>");
            table.append("</tr>");
        }
        return table.append("</table>").toString();
    }
    private String scorePage(String term)throws IOException{
        return request(new URL(base+"/kscj/cjcx_list"),"kksj="+enc(term)+"&kcxz=&kcmc=&xsfs=all",page);
    }
    public String fetchScores(String term)throws IOException{
        String form=request(new URL(base+"/kscj/cjcx_frm"),null,page);
        String html=scorePage(term);
        return term.isEmpty()?completeScores(termOptions(form),html,this::scorePage):html;
    }
}
