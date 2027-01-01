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
        for(String version:new String[]{"Android 4.2.27","Windows 1.1.18"}){
            String sensitive="张三 123456 password token https://private/?cookie=abc";
            int[] exits={14001,15002,15003,16004,17005,18006,16007,16008,16009,16010,16011,16012,16013,16403,15503,16999,-1};
            String[] labels={"01 组件启动 · 内置浏览器启动失败","02 WebVPN · 跨站跳转被拦截","03 WebVPN · 域名解析失败",
                "04 教务页面 · 连接超时","05 统一认证 · 证书或安全连接失败","06 教务直连 · 无法建立连接",
                "07 教务页面 · 网络中断","08 教务页面 · 网页跳转失败","09 教务页面 · 代理认证失败",
                "10 教务页面 · 服务器响应异常","11 教务页面 · 不支持的网址协议","12 教务页面 · 需要身份验证",
                "13 教务页面 · 校方拒绝访问","HTTP 教务页面 · HTTP 403","HTTP WebVPN · HTTP 503","00 教务页面 · 原因未识别","00 网页加载 · 原因未识别"};
            for(int i=0;i<exits.length;i++){
                Feedback.PageFailure page=Feedback.PageFailure.fromExit(exits[i]);
                page.initCause(new java.io.IOException(sensitive));
                Feedback.Log entry=Feedback.record(Feedback.Operation.WEB,page);
                String safe="课表通 "+version+"\n操作：网页登录与同步\n错误：E14-"+labels[i];
                assert entry.preview(version).equals(safe);
                assert draft(entry.link(version),"课表通错误报告").equals(safe);
                assert !entry.toString().contains("张三");
            }
            assert Feedback.record(Feedback.Operation.LOGIN,new java.io.IOException("无法连接"+sensitive)).code.equals("E14-06 教务直连 · 无法建立连接");
            Feedback.clear();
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
