package com.hltz.classreminder;

import java.io.*;
import java.net.*;

final class ApkTransfer {
    interface Progress { void update(int bytes,int total); }
    volatile boolean cancelled;
    void download(String link,File target,Progress progress)throws IOException{
        if(!link.startsWith(Releases.PAGE+"/download/"))throw new IOException();
        URL url=new URL(link);
        for(int hop=0;hop<5;hop++){
            if(cancelled)throw new InterruptedIOException();
            String host=url.getHost();
            if(!"https".equals(url.getProtocol()) ||
                !(host.equals("github.com") || host.endsWith(".githubusercontent.com")))throw new IOException();
            HttpURLConnection c=(HttpURLConnection)url.openConnection();
            try{
                c.setInstanceFollowRedirects(false);
                c.setConnectTimeout(10000);c.setReadTimeout(15000);
                c.setRequestProperty("User-Agent","ClassFlow-Android");
                c.setRequestProperty("Accept-Encoding","identity");
                int code=c.getResponseCode();
                if(code==301 || code==302 || code==303 || code==307 || code==308){
                    url=new URL(url,c.getHeaderField("Location"));continue;
                }
                if(code!=200)throw new IOException();
                int total=c.getContentLength(),count=0;
                final int limit=64*1024*1024;
                if(total>limit)throw new IOException();
                try(InputStream input=c.getInputStream();FileOutputStream out=new FileOutputStream(target)){
                    byte[] buf=new byte[32768];int n;
                    while((n=input.read(buf))!=-1){
                        if(cancelled)throw new InterruptedIOException();
                        count+=n;
                        if(count>limit)throw new IOException();
                        out.write(buf,0,n);
                        progress.update(count,total);
                    }
                }
                if(count==0 || total>=0 && total!=count)throw new IOException();
                return;
            }finally{c.disconnect();}
        }
        throw new IOException();
    }
}
