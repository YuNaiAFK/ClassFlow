package com.hltz.classreminder;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

final class Feedback {
    static final String EMAIL="Shiroko9008@dhqz.edu.eu.org";
    private static final String DELIVERY="\n\n收件人："+EMAIL+"\n请在邮件应用中确认并发送。发件邮箱对收件人可见。";
    static final String HINT="反馈时请附上学校名称和课表网站的登录页网址。";
    static final String NOTICE=HINT+"\n请使用登录前的网址，去掉问号及后面的参数。\n请勿填写账号、密码或验证码，截图请先遮挡个人信息。"+DELIVERY;
    enum Operation { LOGIN("登录"), SEMESTER("登录与整学期同步"), WEEK("刷新周课表"), WEB("网页登录与同步"), GRADES("登录与成绩查询");
        final String label;
        Operation(String label){this.label=label;}
    }
    // Only fixed values cross the reporting boundary. Never keep the throwable.
    static final class Log {
        final Operation operation;
        final String code;
        final String time=new java.text.SimpleDateFormat("HH:mm",java.util.Locale.ROOT).format(new java.util.Date());
        private Log(Operation op,String code){this.operation=op;this.code=code;}
        String preview(String version){
            return "课表通 "+version+"\n操作："+operation.label+"\n错误："+code;
        }
        public String toString(){return time+"  "+operation.label+" · "+code;}
        String link(String version){return mail("课表通错误报告",preview(version));}
    }
    static final String HELP="\n\n日志仅包含上方内容，请勿补充个人信息。"+DELIVERY;
    private static final java.util.ArrayDeque<Log> history=new java.util.ArrayDeque<>();
    static synchronized Log[] history(){return history.toArray(new Log[0]);}
    static synchronized void clear(){history.clear();}
    static Log record(Operation op,Throwable error){
        String msg=error.getMessage();
        if("已取消网页登录，保留原数据".equals(msg)||error instanceof java.util.concurrent.CancellationException)return null;
        String code;
        if("网页加载失败".equals(msg))code="E14 网页加载失败";
        else if(error instanceof java.net.SocketTimeoutException)code="E01 网络超时";
        else if(error instanceof javax.net.ssl.SSLException)code="E02 安全连接失败";
        else if(error instanceof java.net.UnknownHostException)code="E03 域名解析失败";
        else if(error instanceof java.net.SocketException)code="E04 网络连接失败";
        else if("校方提示账号或密码错误".equals(msg))code="E05 登录被拒绝";
        else if("网页验证超时，请重试".equals(msg))code="E06 网页验证超时";
        else if("本地保存失败".equals(msg))code="E10 本地保存失败";
        else if("未读取到完整课表和成绩".equals(msg))code="E11 网页同步不完整";
        else if("请重新确认网页账号".equals(msg))code="E12 网页账号待确认";
        else if(msg!=null && (msg.contains("验证码")||msg.contains("需要网页验证")))code="E13 需要网页验证";
        else if(msg!=null && msg.startsWith("无法连接"))code="E14 教务系统连接失败";
        else if(error instanceof IllegalArgumentException || (msg!=null &&
            (msg.startsWith("未识别到")||msg.startsWith("未能读取")||msg.startsWith("网页数据不完整"))))code="E07 数据格式不匹配";
        else if(error instanceof java.io.IOException)code="E08 请求未完成";
        else code="E09 处理失败";
        Log log=new Log(op,code);
        synchronized(Feedback.class){
            if(history.size()==10)history.removeLast();
            history.addFirst(log);
        }
        return log;
    }
    static String link(String version){
        String body="版本："+version+"\n\n学校名称：\n\n课表网站（登录前的网址，不含参数）：\n\n问题描述或建议：\n\n操作步骤和错误提示：";
        return mail("课表通反馈与建议",body);
    }
    private static String mail(String subject,String body){
        return "mailto:"+EMAIL+"?subject="+encode(subject)+"&body="+encode(body.replace("\n","\r\n"));
    }
    private static String encode(String body){
        try{
            return URLEncoder.encode(body,"UTF-8").replace("+","%20");
        }catch(UnsupportedEncodingException e){throw new AssertionError(e);}
    }
}
