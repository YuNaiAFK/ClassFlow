package com.hltz.classreminder;
import java.net.URL;
import java.io.IOException;

public class SchoolTest {
    static void reject(URL home,String html)throws Exception{
        try{CampusClient.loginBase(home,home,html);throw new AssertionError();}
        catch(IOException expected){}
    }
    private static void expectVerification(String page,boolean submitted)throws Exception{
        try{CampusClient.checkHuali(page,submitted);throw new AssertionError(page);}
        catch(CampusClient.VerificationRequired expected){}
    }
    public static void main(String[] args)throws Exception{
        assert CampusClient.isTablePortal("<title>乘方教学服务系统</title>");
        assert !CampusClient.isTablePortal("<script>let s='乘方教务'</script>强智教务系统");
        String field="<input required name='RANDOMCODE'>";
        String passive="<!--"+field+"--><script>function check(){alert('请输入验证码')}</script>"
            +"<div style='display: none !important'>"+field+"验证码错误</div>"
            +"<input name=RANDOMCODE type=hidden required><input required disabled id=captcha>"
            +"<template>"+field+"</template><span>验证码登录</span>";
        CampusClient.checkHuali(passive,false);
        CampusClient.checkHuali(passive,true);
        CampusClient.checkHuali("<input name=RANDOMCODE placeholder='请输入验证码'>",false);
        expectVerification(field,false);
        expectVerification("请输入验证码",false);
        expectVerification("<div id=error>验证码错误，请重试</div><input name=userPassword>",true);
        expectVerification("验证码不能为空",true);
        try{CampusClient.checkHuali("账号或密码错误"+field,true);throw new AssertionError();}
        catch(IOException e){assert e.getMessage().contains("密码错误");}
        try{CampusClient.checkHuali(passive+"<input name=userPassword>",true);throw new AssertionError();}
        catch(IOException e){assert !(e instanceof CampusClient.VerificationRequired);}
        assert CampusClient.WEBVPN.equals("https://jwgl.webvpn.nepu.edu.cn/");
        try{new CampusClient(CampusClient.NEPU,b->"");throw new AssertionError("WebVPN must not accept app credentials");}
        catch(IllegalArgumentException expected){}
        String site=CampusClient.address("JW.example.edu:10443/home");
        assert site.equals("https://jw.example.edu:10443/home");
        String jw="https://jw.example.edu.cn/";
        assert CampusClient.gateway(jw,"","https://webvpn.example.edu.cn/login?redirect=1");
        assert CampusClient.gateway(jw,"","https://jw.webvpn.example.edu.cn/abc");
        assert CampusClient.gateway(jw,"","https://cas.example.edu.cn/login");
        assert CampusClient.gateway(jw,"https://vpn.external.test:8443/","https://vpn.external.test:8443/abc");
        for(String bad:new String[]{"https://webvpn.other.edu.cn/","https://webvpn.example.edu.cn.fake.test/",
                "http://vpn.example.edu.cn/","https://user@vpn.example.edu.cn","https://evil.example.edu.cn",
                "https://webvpn.example.edu.cn:81/","https://webvpn.example.edu.cn@evil.test"})
            assert !CampusClient.gateway(jw,"",bad);
        assert CampusClient.isWeb(5)&&CampusClient.sameSite(site,site+"?next=1");
        assert !CampusClient.sameSite(site,"https://jw.example.edu:10444/");
        assert !CampusClient.sameSite(site,"https://jw.example.edu.attacker.test:10443/");
        for(String bad:new String[]{"","http://jw.test","https://user@jw.test","jw.test/?token=abc","jw.test/#auth","jw.test:99999"}){
            try{CampusClient.address(bad);throw new AssertionError();}catch(IllegalArgumentException ok){}
        }
        assert CampusClient.isWeb(4)&&CampusClient.isWeb(3)&&!CampusClient.isWeb(2);
        assert CampusClient.isWeb(1)&&CampusClient.portal(1).equals("https://hscas.hstc.edu.cn/cas/login");
        assert CampusClient.portal(3).equals(CampusClient.WEBVPN);
        assert CampusClient.portal(4).equals("https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index");
        try{new CampusClient(1,b->"");throw new AssertionError();}catch(IllegalArgumentException expected){}
        try{new CampusClient(4,b->"");throw new AssertionError();}
        catch(IllegalArgumentException expected){}
        URL campus=new URL(CampusClient.DONGHUA);
        URL slash=CampusClient.campusRedirect(campus,"/jsxsd/");
        assert slash.toString().equals("http://10.10.0.122/jsxsd/");
        assert CampusClient.campusRedirect(slash,"https://10.10.0.122/jsxsd/").getProtocol().equals("https");
        assert CampusClient.campusRedirect(slash,"https://jwc.gzdhxy.com/").getHost().equals("jwc.gzdhxy.com");
        for(String bad:new String[]{"http://example.org/jsxsd/","https://example.org/","https://10.10.0.122:8443/","/other"}){
            try{CampusClient.campusRedirect(campus,bad);throw new AssertionError();}
            catch(IOException expected){}
        }
        String form="<form action='/jsxsd/xk/LoginToXk'><input name='userAccount'><input name='userPassword'><input name='encoded'></form>";
        for(String host:new String[]{"jwgl.hstc.edu.cn","jwc.gzdhxy.com","10.10.0.122"}){
            URL home=new URL("https://"+host+"/");
            assert CampusClient.loginBase(home,home,form).equals("https://"+host+"/jsxsd");
            assert CampusClient.loginBase(home,home,form.replace("/jsxsd/","/")).equals("https://"+host);
            reject(home,form.replace("/jsxsd","https://www.hltz.net/jsxsd"));
            reject(home,form.replace("/jsxsd","http://"+host+"/jsxsd"));
            reject(home,form.replace("encoded","RANDOMCODE encoded"));
            reject(home,"<html>HTTP 412</html>");
            reject(home,form.replace("LoginToXk","unknown"));
        }
        System.out.println("School routing tests passed");
    }
}
