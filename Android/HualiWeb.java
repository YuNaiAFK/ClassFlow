package com.hltz.classreminder;

import android.app.*;
import com.hltz.classreminder.Feedback.PageFailure;
import android.net.Uri;
import android.os.*;
import android.view.*;
import android.webkit.*;
import android.widget.*;
import java.io.*;
import java.util.Scanner;
import java.util.concurrent.*;

final class HualiWeb {
    private static final String HOME="https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx";
    private static final Handler UI=new Handler(Looper.getMainLooper());
    private static HualiWeb active;
    private final String task;
    private int school;
    private String tableHome,site,vpnHome="";
    private boolean entered,usedGateway,resumedVpn;
    private boolean preferGateway;
    private boolean gatewayPage(String url){
        if(site==null||url==null||!trusted(url))return false;
        Uri u=Uri.parse(url);
        return (!CampusClient.sameSite(site,url)||!vpnHome.isEmpty()&&CampusClient.sameSite(vpnHome,url)
            ||u.getHost().matches("(?i)(webvpn|vpn)[0-9]*[.].*"))
            &&!u.getPath().matches("(?i).*/(framework|kscj|xskb|[a-z0-9_]*jsxsd)/.*");
    }
    private void enterSite(){
        entered=true;web.loadUrl(site);
    }
    private volatile PageFailure failure;
    private int stage=PageFailure.ACADEMIC;
    private int phase(String url){
        String host=Uri.parse(url).getHost();
        if(host!=null&&host.matches("(?i)(sso|cas|hscas|auth|authserver|ids|idp)[.].*"))return PageFailure.AUTH;
        if(gatewayPage(url)||site==null&&(school>=3||school==1)&&host!=null&&host.matches("(?i)(webvpn|vpn)[0-9]*[.].*"))
            return PageFailure.VPN;
        return PageFailure.ACADEMIC;
    }
    private static final String VPN="https://webvpn.hstc.edu.cn/";
    private boolean hstcFallback(String url,int reason){
        if(school!=1||usedGateway||!trusted(url)||!"jwgl.hstc.edu.cn".equals(Uri.parse(url).getHost()))return false;
        switch(reason){
            case PageFailure.DNS:case PageFailure.CONNECT:case PageFailure.TIMEOUT:
            case PageFailure.LOST:case PageFailure.REDIRECT:case PageFailure.DENIED:case 403:case 412:
                generation++;resume.setEnabled(false);
                usedGateway=true;web.loadUrl(VPN);return true;
            default:return false;
        }
    }
    private void hstcDenied(String url,int status){
        if(hstcFallback(url,status))return;
        generation++;resume.setEnabled(false);
        problem(status);
        info.setText("校方拒绝访问，请确认网络及校方授权后重试。已保留本地数据。");
    }
    private void problem(int reason){
        if(done)return;
        if(failure!=null&&(reason==PageFailure.UNKNOWN||reason==PageFailure.LOST))return;
        failure=new PageFailure(stage,reason);
        info.setText(failure.getMessage()+"，请检查后重试。");
    }
    private static int category(int error){
        switch(error){
            case WebViewClient.ERROR_HOST_LOOKUP:return PageFailure.DNS;
            case WebViewClient.ERROR_TIMEOUT:return PageFailure.TIMEOUT;
            case WebViewClient.ERROR_FAILED_SSL_HANDSHAKE:return PageFailure.TLS;
            case WebViewClient.ERROR_CONNECT:return PageFailure.CONNECT;
            case WebViewClient.ERROR_IO:return PageFailure.LOST;
            case WebViewClient.ERROR_REDIRECT_LOOP:return PageFailure.REDIRECT;
            case WebViewClient.ERROR_PROXY_AUTHENTICATION:return PageFailure.PROXY;
            case WebViewClient.ERROR_BAD_URL:
            case WebViewClient.ERROR_UNSUPPORTED_SCHEME:return PageFailure.SCHEME;
            case WebViewClient.ERROR_AUTHENTICATION:
            case WebViewClient.ERROR_UNSUPPORTED_AUTH_SCHEME:return PageFailure.AUTH_REQUIRED;
            default:return PageFailure.UNKNOWN;
        }
    }
    private String coursePart="",scorePart="",marker="";
    private boolean background;
    private boolean preset(){return school==0&&!portal()&&!hanshan();}
    private boolean silent(){return background;}
    private boolean partial(){return !coursePart.isEmpty()||!scorePart.isEmpty();}
    private void finishTables(){data="ok:"+(coursePart.isEmpty()?"|":coursePart)+"|"+scorePart+marker;close();}
    private boolean portal(){return tableHome!=null||CampusClient.isWeb(school);}
    private void scan(int ticket){
        UI.postDelayed(()->{if(!done&&ticket==generation&&resume.isEnabled())read();},1500);
    }
    private final CountDownLatch closed=new CountDownLatch(1);
    private String data,script;
    private Dialog dialog;
    private WebView web;
    private TextView info;
    private Button resume;
    private int generation;
    private boolean done;
    private HualiWeb(String task){this.task=task;}

    // Called on the existing sync worker. The UI remains free for manual verification.
    static WebResult login(String task)throws IOException{
        return login(task,0);
    }
    static WebResult login(String task,int school)throws IOException{
        return login(task,school,null);
    }
    static WebResult login(String task,int school,String home)throws IOException{
        return request(task,school,home,false);
    }
    static WebResult request(String task,int school,String home,boolean background)throws IOException{
        return request(task,school,home,background,false);
    }
    static WebResult request(String task,int school,String home,boolean background,boolean preferGateway)throws IOException{
        if(!task.matches("all|grades|[0-9]{4}-[0-9]{2}-[0-9]{2}"))throw new IOException("周次日期无效");
        HualiWeb flow=new HualiWeb(task);flow.school=school;flow.tableHome=home;flow.background=background;flow.preferGateway=preferGateway;
        UI.post(()->{
            try{flow.show();}catch(Exception ex){flow.failure=new PageFailure(PageFailure.INIT,PageFailure.START);flow.close();}
        });
        try{
            if(!flow.closed.await(flow.silent()?25:600,TimeUnit.SECONDS)){
                PageFailure reason=flow.failure;
                if(reason!=null)throw reason;
                throw new IOException("网页验证超时，请重试");
            }
        }catch(InterruptedException e){
            Thread.currentThread().interrupt();throw new IOException("网页登录已中止");
        }finally{UI.post(flow::close);}
        if(flow.failure!=null&&flow.data==null)throw flow.failure;
        if(background&&flow.data==null)throw new IOException("请重新确认网页账号");
        boolean hstcSync=school==1&&home!=null&&!task.equals("grades");
        WebResult result=new WebResult(flow.data,CampusClient.isWeb(school)||hstcSync?(task.equals("all")?"both":"weekly"):
            flow.preset()&&task.equals("all")?"both":task);
        if((flow.preset()||hstcSync)&&task.equals("all")&&result.main.isEmpty())throw result.failure();
        return result;
    }
    static void destroy(Activity a){
        if(active!=null && active.dialog!=null && active.dialog.getOwnerActivity()==a)active.close();
    }
    private boolean hanshan(){return task.equals("hstc");}
    private String home(){return site!=null?site:tableHome!=null?tableHome:portal()?CampusClient.portal(school):hanshan()?"https://hscas.hstc.edu.cn/cas/login":HOME;}
    static void hanshan(MainActivity a){
        HualiWeb login=new HualiWeb("hstc");
        try{login.show();}catch(Exception e){
            login.close();UpdateCheck.failure(a,Feedback.Operation.WEB,new PageFailure(PageFailure.INIT,PageFailure.START));
        }
    }
    private boolean trusted(String url){
        if(url==null)return false;
        if(site!=null)return CampusClient.gateway(site,vpnHome,url);
        Uri u=Uri.parse(url);
        String host=u.getHost();
        if(portal()){
            try{
                java.net.URI uri=java.net.URI.create(url);
                return "https".equals(uri.getScheme())&&uri.getUserInfo()==null&&uri.getHost()!=null
                    &&(tableHome!=null?(school==0?uri.getHost().equals("www.hltz.net"):school==1?uri.getHost().endsWith(".hstc.edu.cn"):
                        uri.getHost().equals("jwc.gzdhxy.com")||uri.getHost().equals("10.10.0.122")):
                        uri.getHost().endsWith(school==1?".hstc.edu.cn":school==3?".nepu.edu.cn":".htc.edu.cn"))
                    &&(uri.getPort()==-1||uri.getPort()==443||("hfzy.vpn.htc.edu.cn".equals(uri.getHost())&&uri.getPort()==10443));
            }catch(IllegalArgumentException invalid){return false;}
        }
        boolean allowed=hanshan()?host!=null && host.endsWith(".hstc.edu.cn"):"www.hltz.net".equalsIgnoreCase(host);
        return "https".equals(u.getScheme()) && allowed
            && u.getUserInfo()==null && (u.getPort()==-1 || u.getPort()==443);
    }
    private void show()throws IOException{
        MainActivity a=WeekRefresh.instance.screen;
        if(active!=null || a==null || a.isFinishing() || a.isDestroyed() || Schools.school(a)!=(hanshan()?1:school)){close();return;}
        if(!hanshan())try(Scanner sc=new Scanner(a.getAssets().open("HualiWeb.js"),"UTF-8")){
            script=sc.useDelimiter("\\A").next();
        }
        if(school==CampusClient.CUSTOM){
            site=CampusClient.address(Schools.prefs(a).getString("siteHome",""));
            vpnHome=Schools.prefs(a).getString("vpnHome","");
            if(!vpnHome.isEmpty())vpnHome=CampusClient.address(vpnHome);
        }
        active=this;
        Shell ui=new Shell(a,Shell.isDark(a));
        dialog=new Dialog(a);dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);dialog.setOwnerActivity(a);
        dialog.setOnDismissListener(d->close());
        dialog.setCanceledOnTouchOutside(false);
        LinearLayout root=ui.column(),bar=new LinearLayout(a);
        root.setBackgroundColor(ui.bg);
        int pad=ui.dp(12);
        TextView title=new TextView(a);Shell.type(title,16,ui.ink);
        title.setText(site!=null?CampusClient.origin(site):portal()?Schools.NAMES[school]:hanshan()?"智慧韩园 · 韩山师范学院":"华立教务  ·  www.hltz.net");title.setPadding(pad,pad,pad,0);root.addView(title);
        info=new TextView(a);Shell.type(info,14,ui.ink);info.setPadding(pad,pad,pad,pad);root.addView(info);
        web=new WebView(a);root.addView(web,new LinearLayout.LayoutParams(-1,0,1));
        Button cancel=new Button(a),reload=new Button(a);resume=new Button(a);
        cancel.setText(hanshan()?"关闭":"取消");reload.setText("重载");resume.setText(CampusClient.isWeb(school)&&!task.equals("all")?"刷新选中周":portal()?"同步课表和成绩":hanshan()?"打开教务系统":task.equals("grades")?"继续查询":"继续同步");
        for(Button b:new Button[]{cancel,reload,resume}){
            ui.style(b);bar.addView(b,new LinearLayout.LayoutParams(0,ui.dp(48),b==resume?2:1));
        }
        bar.setPadding(pad,pad,pad,pad);root.addView(bar);
        cancel.setOnClickListener(v->close());reload.setOnClickListener(v->{
            if(school==1){
                if(usedGateway||failure!=null){
                    generation++;entered=usedGateway=resumedVpn=false;
                    coursePart=scorePart=marker="";
                    resume.setText(task.equals("all")?"同步课表和成绩":"刷新选中周");
                    web.loadUrl(home());return;
                }
                if(stage==PageFailure.AUTH){entered=true;web.loadUrl(CampusClient.HSTC_HOME);}
                else{usedGateway=true;web.loadUrl(VPN);}
            }else if(site!=null&&gatewayPage(web.getUrl()))enterSite();
            else if(!vpnHome.isEmpty()){entered=false;usedGateway=true;web.loadUrl(vpnHome);}
            else web.loadUrl(home());
        });
        resume.setEnabled(false);resume.setOnClickListener(v->{
            if(partial()){finishTables();return;}
            if(hanshan())web.loadUrl("https://jwgl.hstc.edu.cn/");else if(portal()||preset())web.evaluateJavascript("delete window.__classflowTried",r->read());else read();
        });
        WebSettings s=web.getSettings();s.setJavaScriptEnabled(true);s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);s.setAllowContentAccess(false);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        s.setCacheMode(WebSettings.LOAD_NO_CACHE);s.setUseWideViewPort(true);s.setLoadWithOverviewMode(true);
        boolean huali="www.hltz.net".equals(Uri.parse(home()).getHost());
        if(huali){
            int width=a.getResources().getDisplayMetrics().widthPixels-ui.dp(24);
            web.setInitialScale(Math.max(20,Math.round(100f*width/1440)));
            s.setSupportZoom(true);
        }
        s.setBuiltInZoomControls(true);s.setDisplayZoomControls(false);
        web.setWebViewClient(new WebViewClient(){
            @Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){
                if(!r.isForMainFrame()||trusted(r.getUrl().toString()))return false;
                problem("https".equals(r.getUrl().getScheme())?PageFailure.BLOCK:PageFailure.SCHEME);return true;
            }
            @Override public void onPageStarted(WebView v,String url,android.graphics.Bitmap icon){
                generation++;resume.setEnabled(false);
                if(!trusted(url)){v.stopLoading();problem(PageFailure.BLOCK);return;}
                failure=null;stage=phase(url);
                if(school==1){
                    String host=Uri.parse(url).getHost();
                    usedGateway|="webvpn.hstc.edu.cn".equals(host);
                    entered|="jwgl.hstc.edu.cn".equals(host);
                    title.setText("韩山师范学院 · "+host);
                    reload.setText(usedGateway?"重载":stage==PageFailure.AUTH?"教务":"VPN");
                    info.setText(usedGateway?"请完成校方验证，在 WebVPN 中打开教务系统。":stage==PageFailure.AUTH?
                        "请登录智慧韩园，认证成功后若未跳转，请点「教务」。":task.equals("all")?"登录后自动同步课表和各学期成绩。":"仅刷新选中周。");
                    return;
                }
                if(site!=null){
                    title.setText("https://"+Uri.parse(url).getAuthority());
                    boolean gateway=gatewayPage(url);
                    reload.setText(gateway?"教务":vpnHome.isEmpty()?"重载":"VPN");
                    if(gateway){
                        usedGateway=true;
                        info.setText("请完成校方认证，若未自动跳转，请点「教务」。");return;
                    }
                }
                info.setText(partial()?"请打开另一项，或保存已读取的数据":school==1&&tableHome!=null?"请用同一账号在韩山师范学院完成验证，登录后自动读取。":tableHome!=null?"请登录乘方并打开学期课表或成绩查询":CampusClient.isWeb(school)&&!task.equals("all")?"确认登录后仅刷新选中周，不更新成绩。":site!=null?"请在校方网站登录后打开课表和成绩页":portal()?CampusClient.WEBVPN_HINT:hanshan()?"可用微信或智慧韩园 App 扫码，也可选账号或短信登录。验证后可尝试打开教务系统。":"请用同一账号完成校方登录，验证后将自动同步。");
            }
            @Override public void onPageFinished(WebView v,String url){
                if(failure!=null||!url.equals(v.getUrl()))return;
                resume.setEnabled(trusted(url));
                if(huali&&trusted(url))v.evaluateJavascript("(function(){let m=document.querySelector('meta[name=viewport]')||document.head.appendChild(document.createElement('meta'));m.name='viewport';m.content='width=1440,user-scalable=yes,maximum-scale=5';})()",null);
                if((portal()||preset())&&trusted(url))scan(generation);
            }
            @Override public void onReceivedHttpError(WebView v,WebResourceRequest r,WebResourceResponse response){
                if(r.isForMainFrame()&&response.getStatusCode()>=400){
                    if(school==1&&(response.getStatusCode()==403||response.getStatusCode()==412)){
                        hstcDenied(r.getUrl().toString(),response.getStatusCode());return;
                    }
                    problem(response.getStatusCode()<=599?response.getStatusCode():PageFailure.RESPONSE);
                }
            }
            @Override public void onReceivedSslError(WebView v,SslErrorHandler handler,android.net.http.SslError error){
                handler.cancel();
                if(error.getUrl()!=null&&error.getUrl().equals(v.getUrl()))problem(PageFailure.TLS);
            }
            @Override public void onReceivedError(WebView v,WebResourceRequest r,WebResourceError e){
                if(r.isForMainFrame()&&!usedGateway&&!vpnHome.isEmpty()){
                    usedGateway=true;v.loadUrl(vpnHome);return;
                }
                if(r.isForMainFrame()){
                    int reason=category(e.getErrorCode());
                    if(!hstcFallback(r.getUrl().toString(),reason))problem(reason);
                }
            }
        });
        dialog.setContentView(root);
        if(!silent()){
            dialog.show();
            dialog.getWindow().setLayout(-1,-1);
            dialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
        if(CampusClient.isWeb(school)){
            usedGateway=!vpnHome.isEmpty()&&!silent()&&(preferGateway||!AccountPanel.signedIn(Schools.prefs(a)));
            web.loadUrl(usedGateway?vpnHome:home());return;
        }
        CookieManager.getInstance().removeAllCookies(ok->{if(!done)web.loadUrl(home());});
    }
    private void read(){
        if(done || !trusted(web.getUrl()))return;
        resume.setEnabled(false);if(!portal()&&!preset())info.setText("正在读取教务数据…");
        int ticket=++generation;
        String url=web.getUrl();
        String origin=site==null?"null":org.json.JSONObject.quote(CampusClient.origin(url));
        boolean gateway=!entered&&gatewayPage(url);
        web.evaluateJavascript(script+"('"+task+"',"+school+","+(tableHome!=null)+","+origin+","+gateway+","+(entered||usedGateway)+")",r->{
            if(done||ticket!=generation)return;
            if(school==1&&"\"denied\"".equals(r)){hstcDenied(url,PageFailure.DENIED);return;}
            if(school==1&&"\"academic\"".equals(r)&&usedGateway&&!resumedVpn){
                resumedVpn=true;web.loadUrl(VPN);return;
            }
            if(school==1&&"\"academic\"".equals(r)&&!entered&&!usedGateway){
                entered=true;web.loadUrl(CampusClient.HSTC_HOME);return;
            }
            if(gateway&&"\"enter\"".equals(r)){enterSite();return;}
            if((portal()||preset())&&!"true".equals(r)){resume.setEnabled(true);scan(ticket);return;}
            if(preset()||site!=null&&"www.hltz.net".equals(Uri.parse(site).getHost()))
                info.setText(task.equals("all")?"正在同步课表和全部学期成绩…":"正在读取教务数据…");
            poll(ticket,0);
        });
    }
    private void poll(int ticket,int n){
        if(done || generation!=ticket)return;
        web.evaluateJavascript("(()=>{const x=window.__classflowResult;return x&&x.value==='wait'&&x.stage==='terms'?'terms:'+x.count:x&&x.value})()",r->{
            if(done || ticket!=generation)return;
            if(r!=null&&r.matches("\"terms:[0-9]+/[0-9]+\"")&&n<900){
                info.setText("正在同步全部学期成绩 "+r.substring(7,r.length()-1));
                UI.postDelayed(()->poll(ticket,n+1),300);return;
            }
            if("\"wait\"".equals(r) && n<(portal()?240:120)){UI.postDelayed(()->poll(ticket,n+1),300);return;}
            if("\"identity\"".equals(r)){
                coursePart=scorePart=marker="";
                if(silent()){close();return;}
                info.setText("检测到多个学号，已停止合并。请重新登录并确认账号。");
                resume.setText("重试");resume.setEnabled(true);return;
            }
            if(r!=null&&r.startsWith("\"cf:")&&r.endsWith("\"")){
                int mark=r.lastIndexOf('#');
                String next=mark<0?"":r.substring(mark,r.length()-1);
                if(!next.equals(marker)){coursePart="";scorePart="";marker=next;}
                if(mark>=0)r=r.substring(0,mark)+"\"";
                String[] parts=r.substring(4,r.length()-1).split("\\|",-1);
                if(parts.length==3){
                    if(!parts[0].isEmpty()&&!parts[1].isEmpty())coursePart=parts[0]+"|"+parts[1];
                    if(!parts[2].isEmpty())scorePart=parts[2];
                    if(!coursePart.isEmpty()&&!scorePart.isEmpty()){finishTables();return;}
                    info.setText(coursePart.isEmpty()?"已读取成绩，请打开学期课表":"已读取课表，请打开成绩查询");
                    resume.setText("保存已读取项");resume.setEnabled(true);scan(ticket);return;
                }
            }
            if(r!=null && r.startsWith("\"ok:")){
                try{data=(String)new org.json.JSONTokener(r).nextValue();close();return;}
                catch(org.json.JSONException ignored){}
            }
            info.setText("\"calendar\"".equals(r)?"请打开含第一周日期的学期课表":"请打开学期课表和成绩查询页，使用完整列表。");resume.setEnabled(true);if(portal())scan(ticket);
        });
    }
    private void close(){
        if(done)return;
        done=true;
        try{
            if(dialog!=null && dialog.isShowing())dialog.dismiss();
            if(hanshan()&&failure!=null&&dialog!=null&&dialog.getOwnerActivity()!=null)
                UpdateCheck.failure(dialog.getOwnerActivity(),Feedback.Operation.WEB,failure);
            if(web!=null){
                if(web.getParent() instanceof ViewGroup)((ViewGroup)web.getParent()).removeView(web);
                boolean abandoned=CampusClient.isWeb(school)&&data==null&&!AccountPanel.signedIn(Schools.prefs(web.getContext()));
                web.destroy();
                if(!CampusClient.isWeb(school)||abandoned)Schools.clearWebSession();
                else CookieManager.getInstance().flush();
            }
        }finally{if(active==this)active=null;closed.countDown();}
    }
}
