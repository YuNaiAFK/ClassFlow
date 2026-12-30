package com.hltz.classreminder;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

final class Feedback {
    static final String HINT="反馈时请附上学校名称和课表网站的登录页网址。";
    static final String NOTICE=HINT+"\n请使用登录前的网址，去掉问号及后面的参数。\n\nGitHub 反馈公开可见。请勿填写账号、密码或验证码，截图请先遮挡个人信息。";
    static String link(String version){
        String body="版本："+version+"\n\n学校名称：\n\n课表网站（登录前的网址，不含参数）：\n\n问题描述或建议：\n\n操作步骤和错误提示：\n\n<!-- 请勿提交账号、密码或验证码，截图请先遮挡个人信息。 -->";
        try{
            return "https://github.com/YuNaiAFK/ClassFlow/issues/new?body="+URLEncoder.encode(body,"UTF-8").replace("+","%20");
        }catch(UnsupportedEncodingException e){throw new AssertionError(e);}
    }
}
