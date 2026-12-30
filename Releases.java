package com.hltz.classreminder;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import org.json.*;

final class Releases {
    static final String PAGE="https://github.com/YuNaiAFK/ClassFlow/releases";
    static final String API="https://api.github.com/repos/YuNaiAFK/ClassFlow/releases?per_page=30";
    final String version,notes,url;
    final boolean preview;

    Releases(String tag,JSONObject item,String url){
        version=tag.substring(1);
        notes=item.optString("body","").trim();
        preview=item.optBoolean("prerelease");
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
        JSONArray list=new JSONArray(json);
        Releases best=null;
        for(int i=0;i<list.length();i++){
            JSONObject item=list.getJSONObject(i);
            String tag=item.optString("tag_name");
            if(item.optBoolean("draft") || !tag.matches("v[0-9]{1,8}([.][0-9]{1,8}){2}"))continue;
            JSONArray assets=item.optJSONArray("assets");
            if(assets==null)continue;
            for(int j=0;j<assets.length();j++){
                JSONObject file=assets.getJSONObject(j);
                String name=file.optString("name");
                if(!name.matches("[a-zA-Z0-9_.-]+[.]apk") || !"uploaded".equals(file.optString("state")))continue;
                String link=PAGE+"/download/"+tag+"/"+name;
                if(!link.equals(file.optString("browser_download_url")))continue;
                Releases candidate=new Releases(tag,item,link);
                if(best==null || compare(candidate.version,best.version)>0)best=candidate;
                break;
            }
        }
        if(best==null)throw new IOException("No matching APK");
        return best;
    }
    static Releases fetch()throws Exception{
        HttpURLConnection c=(HttpURLConnection)new URL(API).openConnection();
        try{
            c.setConnectTimeout(8000);c.setReadTimeout(12000);
            c.setUseCaches(false);c.setInstanceFollowRedirects(false);
            c.setRequestProperty("User-Agent","ClassFlow-Android");
            c.setRequestProperty("Accept","application/vnd.github+json");
            if(c.getResponseCode()!=200)throw new IOException();
            try(InputStream in=c.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] buf=new byte[8192];int n;
                while((n=in.read(buf))!=-1){
                    if(out.size()+n>2097152)throw new IOException();
                    out.write(buf,0,n);
                }
                return select(new String(out.toByteArray(),StandardCharsets.UTF_8));
            }
        }finally{c.disconnect();}
    }
}
