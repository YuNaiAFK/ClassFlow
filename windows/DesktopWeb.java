package com.hltz.classreminder;

import java.nio.file.*;
import java.io.*;
import java.nio.charset.StandardCharsets;

final class DesktopWeb {
    private static Process start(String task)throws IOException{
        Path root=Path.of(System.getProperty("jpackage.app-path","课表通.exe")).toAbsolutePath().getParent();
        Path helper=root.resolve("web/HualiWeb.exe");
        if(!Files.isRegularFile(helper))throw new IOException("内置登录组件缺失，请重新运行单文件版");
        return new ProcessBuilder(helper.toString(),task).directory(helper.getParent().toFile()).start();
    }
    static Process hanshan()throws IOException{return start("hstc");}
    static WebResult login(boolean grades)throws IOException{
        String task=grades?"grades":"all";
        return receive(start(task),task);
    }
    static WebResult tables(int school,String url,boolean grades)throws IOException{
        String task=grades?"grades":"all";
        String host=java.net.URI.create(url).getHost();
        String route=school==1?"hstc":school==2?("10.10.0.122".equals(host)?"lan":"dh"):"hltz";
        return receive(start(route+":"+task),task);
    }
    static void logout(int school)throws IOException{
        Process p=start(school+":logout");
        try{if(p.waitFor()!=0)throw new IOException("无法清除网页登录状态");}
        catch(InterruptedException e){Thread.currentThread().interrupt();throw new IOException("退出中止");}
    }
    static WebResult portal(int school,String date,boolean auto)throws IOException{
        if(date.isEmpty())return receive(start(school+":all"),"both");
        if(!date.matches("\\d{4}-\\d{2}-\\d{2}"))throw new IOException("周次日期无效");
        return receive(start(school+":"+(auto?"auto":"week")+":"+date),"weekly");
    }
    private static WebResult receive(Process p,String task)throws IOException{
        try(BufferedReader in=p.inputReader(StandardCharsets.UTF_8)){
            String data=in.readLine();
            if(p.waitFor()!=0)throw new IOException("内置登录无法启动，请检查 Microsoft Edge WebView2 运行时");
            return new WebResult(data,task);
        }catch(InterruptedException e){
            Thread.currentThread().interrupt();throw new IOException("网页登录已中止");
        }finally{if(p.isAlive())p.destroy();}
    }
}
