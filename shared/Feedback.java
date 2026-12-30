package com.hltz.classreminder;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

final class Feedback {
    static final String HINT="反馈时请附上学校名称和课表网站的登录页网址。";
    static final String NOTICE=HINT+"\n请使用登录前的网址，去掉问号及后面的参数。\n\nGitHub 反馈公开可见。请勿填写账号、密码或验证码，截图请先遮挡个人信息。";
    enum Operation { LOGIN("登录"), SEMESTER("登录与整学期同步"), WEEK("刷新周课表"), WEB("网页登录与同步"), GRADES("登录与成绩查询");
        final String label;
        Operation(String label){this.label=label;}
    }
    // Only fixed values cross the reporting boundary. Never keep the throwable.
    static final class Log {
        final Operation operation;
        final String code;
        private Log(Operation op,String code){this.operation=op;this.code=code;}
        String preview(String version){
            return "课表通 "+version+"\n操作："+operation.label+"\n错误："+code;
        }
        String link(String version){return issue(preview(version));}
    }
    static final String HELP="\n\n可将以上日志发给开发者。GitHub 反馈公开可见，打开草稿后需自行提交。请勿补充个人信息。";
    static volatile Log latest;
    static Log record(Operation op,Throwable error){
        String msg=error.getMessage();
        if("已取消网页登录，保留原数据".equals(msg)||error instanceof java.util.concurrent.CancellationException)return null;
        String code;
        if(error instanceof java.net.SocketTimeoutException)code="网络超时";
        else if(error instanceof javax.net.ssl.SSLException)code="安全连接失败";
        else if(error instanceof java.net.UnknownHostException)code="域名解析失败";
        else if(error instanceof java.net.SocketException)code="网络连接失败";
        else if("校方提示账号或密码错误".equals(msg))code="登录被拒绝";
        else if("网页验证超时，请重试".equals(msg))code="网页验证超时";
        else if(error instanceof IllegalArgumentException || (msg!=null &&
            (msg.startsWith("未识别到")||msg.startsWith("未能读取")||msg.startsWith("网页数据不完整"))))code="数据格式不匹配";
        else if(error instanceof java.io.IOException)code="请求未完成";
        else code="处理失败";
        Log log=new Log(op,code);
        latest=log;
        return log;
    }
    static String link(String version){
        String body="版本："+version+"\n\n学校名称：\n\n课表网站（登录前的网址，不含参数）：\n\n问题描述或建议：\n\n操作步骤和错误提示：\n\n<!-- 请勿提交账号、密码或验证码，截图请先遮挡个人信息。 -->";
        return issue(body);
    }
    private static String issue(String body){
        try{
            return "https://github.com/YuNaiAFK/ClassFlow/issues/new?body="+URLEncoder.encode(body,"UTF-8").replace("+","%20");
        }catch(UnsupportedEncodingException e){throw new AssertionError(e);}
    }
}
