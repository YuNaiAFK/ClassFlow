package com.hltz.classreminder;
import java.net.URL;
import java.io.IOException;

public class SchoolTest {
    static void reject(URL home,String html)throws Exception{
        try{SchoolClient.loginBase(home,home,html);throw new AssertionError();}
        catch(IOException expected){}
    }
    public static void main(String[] args)throws Exception{
        String form="<form action='/jsxsd/xk/LoginToXk'><input name='userAccount'><input name='userPassword'><input name='encoded'></form>";
        for(String host:new String[]{"jwgl.hstc.edu.cn","jwc.gzdhxy.com"}){
            URL home=new URL("https://"+host+"/");
            assert SchoolClient.loginBase(home,home,form).equals("https://"+host+"/jsxsd");
            assert SchoolClient.loginBase(home,home,form.replace("/jsxsd/","/")).equals("https://"+host);
            reject(home,form.replace("/jsxsd","https://www.hltz.net/jsxsd"));
            reject(home,form.replace("/jsxsd","http://"+host+"/jsxsd"));
            reject(home,form.replace("encoded","RANDOMCODE encoded"));
            reject(home,"<html>HTTP 412</html>");
            reject(home,form.replace("LoginToXk","unknown"));
        }
        System.out.println("School routing tests passed");
    }
}
