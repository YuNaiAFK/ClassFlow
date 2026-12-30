package com.hltz.classreminder;
import java.net.*;
class FeedbackTest {
    static String draft(String link,String subject)throws Exception{
        assert URI.create(link).getScheme().equals("mailto");
        String decoded=URLDecoder.decode(link,"UTF-8");
        String prefix="mailto:Shiroko9008@dhqz.edu.eu.org?subject="+subject+"&body=";
        assert decoded.startsWith(prefix);
        return decoded.substring(prefix.length()).replace("\r\n","\n");
    }
    public static void main(String[] args)throws Exception{
        for(String version:new String[]{"Android 4.2.21","Windows 1.1.12"}){
            String sensitive="张三 123456 password token https://private/?cookie=abc";
            Throwable failure=new java.net.SocketTimeoutException(sensitive);
            failure.initCause(new Exception(sensitive));
            Feedback.Log log=Feedback.record(Feedback.Operation.WEEK,failure);
            String expected="课表通 "+version+"\n操作：刷新周课表\n错误：E01 网络超时";
            assert log.preview(version).equals(expected);
            assert draft(log.link(version),"课表通错误报告").equals(expected);
            assert Feedback.record(Feedback.Operation.WEB,new java.io.IOException("已取消网页登录，保留原数据"))==null;
            assert Feedback.history()[0]==log;
            assert Feedback.record(Feedback.Operation.LOGIN,new Exception(sensitive)).code.equals("E09 处理失败");
            for(int i=0;i<12;i++)Feedback.record(Feedback.Operation.WEB,new Exception(sensitive));
            assert Feedback.history().length==10;
            for(Feedback.Log entry:Feedback.history())assert !entry.preview(version).contains("张三");
            Feedback.clear();
            assert Feedback.history().length==0;
            String body=draft(Feedback.link(version),"课表通反馈与建议");
            assert body.startsWith("版本："+version)&&body.contains("学校名称：")&&body.contains("课表网站")&&body.contains("问题描述");
        }
        System.out.println("Feedback tests passed");
    }
}
