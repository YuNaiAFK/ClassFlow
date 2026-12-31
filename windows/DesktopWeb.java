package com.hltz.classreminder;

import java.nio.file.*;
import com.hltz.classreminder.Feedback.PageFailure;
import java.io.*;
import java.nio.charset.StandardCharsets;

final class DesktopWeb {
    private static Process start(String task)throws IOException{
        Path root=Path.of(System.getProperty("jpackage.app-path","课表通.exe")).toAbsolutePath().getParent();
        Path helper=root.resolve("web/HualiWeb.exe");
        try{return new ProcessBuilder(helper.toString(),task).directory(helper.getParent().toFile()).start();}
        catch(IOException|SecurityException unavailable){throw new PageFailure(PageFailure.INIT,PageFailure.START);}
    }
    static IOException failure(int status){
        if(status==6)return new IOException("网页验证超时，请重试");
        if(status==12)return new IOException("请重新确认网页账号");
        if(status==2)return new PageFailure(PageFailure.INIT,PageFailure.START);
        return PageFailure.fromExit(status);
    }
    static Process hanshan()throws IOException{return start("hstc");}
    static WebResult login(boolean grades)throws IOException{
        String task=grades?"grades":"all";
        WebResult result=receive(start(task),grades?task:"both");
        if(!grades&&result.main.isEmpty())throw result.failure();
        return result;
    }
    static WebResult tables(int school,String url,boolean grades)throws IOException{
        String task=grades?"grades":"all";
        String host=java.net.URI.create(url).getHost();
        String route=school==1?"hstc":school==2?("10.10.0.122".equals(host)?"lan":"dh"):"hltz";
        WebResult result=receive(start(route+":"+task),school==1&&!grades?"both":task);
        if(school==1&&!grades&&result.main.isEmpty())throw result.failure();
        return result;
    }
    // Keep the last blank WebView alive for session-only cookies. Closing the
    // pipe (including JVM exit) closes it; no cookies are exported to Java.
    private static Process session;
    private static synchronized void retain(Process next){
        if(session!=null)try{session.getOutputStream().close();}
        catch(IOException closed){session.destroy();}
        session=next;
    }
    static void logout(int school)throws IOException{
        retain(null);
        Process p=start(school+":logout");
        try{if(p.waitFor()!=0)throw new IOException("无法清除网页登录状态");}
        catch(InterruptedException e){Thread.currentThread().interrupt();throw new IOException("退出中止");}
    }
    static WebResult portal(int school,String date,boolean auto,String home,String vpn,boolean first)throws IOException{
        if(!date.isEmpty()&&!date.matches("\\d{4}-\\d{2}-\\d{2}"))throw new IOException("周次日期无效");
        Process child=start(school+(date.isEmpty()?":all":(auto?":auto:":":week:")+date));
        if(school==CampusClient.CUSTOM){
            try{
                Writer out=child.outputWriter(StandardCharsets.UTF_8);
                out.write(java.net.URI.create(home).toASCIIString()+"\n");
                out.write(java.net.URI.create(vpn).toASCIIString()+"\n");
                out.write(first?"first\n":"resume\n");out.flush();
            }catch(IOException ex){child.destroy();throw ex;}
        }
        return receive(child,date.isEmpty()?"both":"weekly",true);
    }
    private static WebResult receive(Process p,String task)throws IOException{
        return receive(p,task,false);
    }
    private static WebResult receive(Process p,String task,boolean portal)throws IOException{
        boolean kept=false;
        try(BufferedReader in=p.inputReader(StandardCharsets.UTF_8)){
            String data=in.readLine();
            if(portal&&data!=null){
                WebResult result=new WebResult(data,task);
                retain(p);kept=true;return result;
            }
            int status=p.waitFor();
            if(status!=0)throw failure(status);
            return new WebResult(data,task);
        }catch(InterruptedException e){
            Thread.currentThread().interrupt();throw new IOException("网页登录已中止");
        }finally{if(!kept&&p.isAlive())p.destroy();}
    }
}
