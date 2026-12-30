package com.hltz.classreminder;
import java.net.URL;
import java.io.IOException;

public class SchoolTest {
    static void reject(URL home,String html)throws Exception{
        try{CampusClient.loginBase(home,home,html);throw new AssertionError();}
        catch(IOException expected){}
    }
    public static void main(String[] args)throws Exception{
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
