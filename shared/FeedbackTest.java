package com.hltz.classreminder;
import java.net.*;
class FeedbackTest {
    public static void main(String[] args)throws Exception{
        for(String version:new String[]{"Android 4.2.18","Windows 1.1.10"}){
            String sensitive="张三 123456 password token https://private/?cookie=abc";
            Throwable failure=new java.net.SocketTimeoutException(sensitive);
            failure.initCause(new Exception(sensitive));
            Feedback.Log log=Feedback.record(Feedback.Operation.WEEK,failure);
            String expected="课表通 "+version+"\n操作：刷新周课表\n错误：E01 网络超时";
            assert log.preview(version).equals(expected);
            assert URLDecoder.decode(URI.create(log.link(version)).getRawQuery(),"UTF-8").equals("body="+expected);
            assert Feedback.record(Feedback.Operation.WEB,new java.io.IOException("已取消网页登录，保留原数据"))==null;
            assert Feedback.history()[0]==log;
            assert Feedback.record(Feedback.Operation.LOGIN,new Exception(sensitive)).code.equals("E09 处理失败");
            for(int i=0;i<12;i++)Feedback.record(Feedback.Operation.WEB,new Exception(sensitive));
            assert Feedback.history().length==10;
            for(Feedback.Log entry:Feedback.history())assert !entry.preview(version).contains("张三");
            Feedback.clear();
            assert Feedback.history().length==0;
            URI link=URI.create(Feedback.link(version));
            assert link.getScheme().equals("https")&&link.getHost().equals("github.com");
            assert link.getPath().equals("/YuNaiAFK/ClassFlow/issues/new");
            String body=URLDecoder.decode(link.getRawQuery(),"UTF-8");
            assert body.startsWith("body=版本："+version)&&body.contains("学校名称：")&&body.contains("课表网站")&&body.contains("问题描述");
        }
        System.out.println("Feedback tests passed");
    }
}
