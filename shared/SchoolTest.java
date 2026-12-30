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
        assert CampusClient.WEBVPN.equals("https://webvpn.nepu.edu.cn/");
        try{new CampusClient(CampusClient.NEPU,b->"");throw new AssertionError("WebVPN must not accept app credentials");}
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
