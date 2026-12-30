package com.hltz.classreminder;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import org.json.*;

final class Releases {
    static final String PAGE="https://github.com/YuNaiAFK/ClassFlow/releases";
    static final String API="https://api.github.com/repos/YuNaiAFK/ClassFlow/releases/latest";
    final String version,notes,url;

    Releases(String tag,JSONObject item,String url){
        version=tag.substring(1);
        notes=item.optString("body","").trim();
        this.url=url;
    }
    static int compare(String left,String right){
        String[] a=left.split("[.]"), b=right.split("[.]");
        for(int i=0;i<3;i++){
            int d=Integer.compare(Integer.parseInt(a[i]),Integer.parseInt(b[i]));
            if(d!=0)return d;
        }
        return 0;
    }
    static Releases select(String json)throws JSONException,IOException{
        JSONObject item=new JSONObject(json);
        String tag=item.optString("tag_name");
        if(item.optBoolean("draft",true) || item.optBoolean("prerelease",true)
                || !tag.matches("v[0-9]{1,8}([.][0-9]{1,8}){2}"))
            throw new IOException("Not a published stable release");
        JSONArray assets=item.getJSONArray("assets");
        for(int j=0;j<assets.length();j++){
            JSONObject file=assets.getJSONObject(j);
            String name=file.optString("name");
            if(!name.matches("[a-zA-Z0-9_.-]+[.]apk") || !"uploaded".equals(file.optString("state")))continue;
            String link=PAGE+"/download/"+tag+"/"+name;
            if(link.equals(file.optString("browser_download_url")))return new Releases(tag,item,link);
        }
        throw new IOException("No matching APK");
    }
    private static volatile long limitedUntil;
    static boolean limited(){return limitedUntil>System.currentTimeMillis();}
    static Releases fetch(String current)throws Exception{
        if(!limited()){
            try{return select(request(API));}
            catch(IOException | JSONException unavailable){ /* Try GitHub's stable release page. */ }
        }
        String location=request(PAGE+"/latest");
        String prefix=PAGE+"/tag/";
        if(location==null || !location.startsWith(prefix))throw new IOException();
        String tag=location.substring(prefix.length());
        if(!tag.matches("v[0-9]{1,8}([.][0-9]{1,8}){2}"))throw new IOException();
        String assets=PAGE+"/expanded_assets/"+tag;
        String base=PAGE+"/download/"+tag+"/";
        for(org.jsoup.nodes.Element a:org.jsoup.Jsoup.parse(request(assets),assets).select("a[href]")){
            String link=a.absUrl("href");
            if(!link.startsWith(base)||!link.substring(base.length()).matches("[a-zA-Z0-9_.-]+[.]apk"))continue;
            JSONObject info=new JSONObject();
            if(compare(tag.substring(1),current)>0){
                try{
                    org.jsoup.nodes.Element body=org.jsoup.Jsoup.parse(request(location)).selectFirst(".markdown-body");
                    if(body!=null)info.put("body",body.wholeText());
                }catch(IOException ignored){ /* Notes are optional. */ }
            }
            return new Releases(tag,info,link);
        }
        throw new IOException("No matching APK");
    }
    private static String request(String url)throws IOException{
        HttpURLConnection c=(HttpURLConnection)new URL(url).openConnection();
        try{
            c.setConnectTimeout(8000);c.setReadTimeout(12000);
            c.setUseCaches(false);c.setInstanceFollowRedirects(false);
            c.setRequestProperty("User-Agent","ClassFlow-Android");
            if(API.equals(url))c.setRequestProperty("Accept","application/vnd.github+json");
            int status=c.getResponseCode();
            if(url.equals(PAGE+"/latest")){
                if(status!=302 && status!=301 && status!=307)throw new IOException();
                return c.getHeaderField("Location");
            }
            if(API.equals(url) && (status==429 || (status==403 && "0".equals(c.getHeaderField("X-RateLimit-Remaining"))))){
                long now=System.currentTimeMillis();
                long reset=1000L*c.getHeaderFieldInt("X-RateLimit-Reset",0);
                limitedUntil=reset>now?Math.min(reset,now+3600000):now+300000;
            }
            if(status!=200)throw new IOException();
            try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] buf=new byte[8192];int n;
                while((n=in.read(buf))!=-1){
                    if(out.size()+n>2097152)throw new IOException();
                    out.write(buf,0,n);
                }
                return new String(out.toByteArray(),StandardCharsets.UTF_8);
            }
        }finally{c.disconnect();}
    }
}
