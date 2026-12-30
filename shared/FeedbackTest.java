package com.hltz.classreminder;
import java.net.*;
class FeedbackTest {
    public static void main(String[] args)throws Exception{
        for(String version:new String[]{"Android 4.2.13","Windows 1.1.5"}){
            URI link=URI.create(Feedback.link(version));
            assert link.getScheme().equals("https")&&link.getHost().equals("github.com");
            assert link.getPath().equals("/YuNaiAFK/ClassFlow/issues/new");
            String body=URLDecoder.decode(link.getRawQuery(),"UTF-8");
            assert body.startsWith("body=版本："+version)&&body.contains("学校名称：")&&body.contains("课表网站")&&body.contains("问题描述");
        }
        System.out.println("Feedback tests passed");
    }
}
