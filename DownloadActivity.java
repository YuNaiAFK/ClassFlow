package com.hltz.classreminder;

import android.app.*;
import android.os.*;
import android.content.*;
import android.content.pm.*;
import android.net.Uri;
import android.provider.Settings;
import android.widget.*;
import java.io.*;
import java.util.Arrays;

public final class DownloadActivity extends Activity {
    private final ApkTransfer transfer=new ApkTransfer();
    private boolean returning;
    private String version;
    private File apk;
    private TextView status;
    private ProgressBar bar;
    private Button action;
    private int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    static void launch(Activity a,Releases r){
        a.startActivity(new Intent(a,DownloadActivity.class).putExtra("version",r.version).putExtra("asset",r.url));
    }
    @Override protected void onCreate(Bundle state){
        Shell.applyTheme(this);
        super.onCreate(state);
        Shell ui=new Shell(this,Shell.isDark(this));
        version=getIntent().getStringExtra("version");
        apk=new File(getCacheDir(),"update-"+version+".apk");
        LinearLayout body=ui.column();
        body.setPadding(dp(24),dp(48),dp(24),dp(16));
        body.setBackgroundColor(ui.bg);
        TextView title=new TextView(this);
        Shell.type(title,22,ui.ink);title.setText("更新课表通 · "+version);
        body.addView(title);
        status=new TextView(this);Shell.type(status,15,ui.ink);
        status.setPadding(0,dp(28),0,dp(12));body.addView(status);
        bar=new ProgressBar(this,null,android.R.attr.progressBarStyleHorizontal);
        body.addView(bar,-1,dp(16));
        action=new Button(this);ui.style(action);
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,dp(48));lp.topMargin=dp(28);
        body.addView(action,lp);
        setContentView(body);
        begin();
    }
    boolean valid(File file)throws Exception{
        PackageManager pm=getPackageManager();
        PackageInfo next=pm.getPackageArchiveInfo(file.getAbsolutePath(),PackageManager.GET_SIGNATURES);
        PackageInfo now=pm.getPackageInfo(getPackageName(),PackageManager.GET_SIGNATURES);
        return next!=null && getPackageName().equals(next.packageName) && version.equals(next.versionName)
            && next.versionCode>now.versionCode && now.signatures!=null && now.signatures.length>0
            && Arrays.equals(now.signatures,next.signatures);
    }
    void begin(){
        status.setText("正在准备下载…");bar.setIndeterminate(true);
        action.setText("取消下载");action.setOnClickListener(v->{transfer.cancelled=true;finish();});
        new Thread(()->{
            File part=null;
            boolean invalid=false;
            try{
                if(!apk.exists() || !valid(apk)){
                    part=File.createTempFile("classflow-",".part",getCacheDir());
                    transfer.download(getIntent().getStringExtra("asset"),part,(bytes,total)->runOnUiThread(()->{
                        if(transfer.cancelled)return;
                        bar.setIndeterminate(total<=0);
                        int percent=total>0?(int)(100L*bytes/total):0;
                        bar.setProgress(percent);
                        status.setText("正在下载  "+bytes/1024+" KB"+(total>0?" / "+total/1024+" KB · "+percent+"%":""));
                    }));
                    if(transfer.cancelled)return;
                    invalid=true;
                    if(!valid(part))throw new IOException();
                    invalid=false;
                    if(!part.renameTo(apk))throw new IOException();
                }
                runOnUiThread(()->{
                    if(transfer.cancelled)return;
                    bar.setIndeterminate(false);bar.setProgress(100);
                    status.setText("下载完成，已验证版本和应用签名。");
                    action.setText("安装更新");action.setOnClickListener(v->install());
                });
            }catch(Exception e){
                String message=invalid?"安装包版本或签名不匹配，已停止安装。":"下载失败，请检查网络后重试。";
                runOnUiThread(()->{
                    if(transfer.cancelled)return;
                    status.setText(message);bar.setIndeterminate(false);bar.setProgress(0);
                    action.setText("重新下载");action.setOnClickListener(v->begin());
                });
            }finally{if(part!=null)part.delete();}
        },"update-download").start();
    }
    void install(){
        try{
            if(Build.VERSION.SDK_INT>=26 && !getPackageManager().canRequestPackageInstalls()){
                returning=true;
                status.setText("请允许课表通安装应用，返回后继续。");
                startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,Uri.parse("package:"+getPackageName())));
                return;
            }
            Uri uri=Uri.parse("content://"+getPackageName()+".updates/"+apk.getName());
            startActivity(new Intent(Intent.ACTION_VIEW).setDataAndType(uri,UpdateProvider.TYPE)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION));
        }catch(ActivityNotFoundException|SecurityException e){
            returning=false;status.setText("无法打开系统安装程序，请检查安装权限。");
        }
    }
    @Override protected void onResume(){
        super.onResume();
        if(returning){
            returning=false;
            if(Build.VERSION.SDK_INT>=26 && getPackageManager().canRequestPackageInstalls())install();
        }
    }
    @Override protected void onDestroy(){transfer.cancelled=true;super.onDestroy();}
}
