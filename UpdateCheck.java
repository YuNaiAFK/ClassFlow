package com.hltz.classreminder;

import android.app.*;
import android.content.*;
import android.net.Uri;
import android.view.Gravity;
import android.widget.*;

final class UpdateCheck {
    static void install(Shell ui,LinearLayout panel){
        Activity a=ui.a;
        final String current;
        try{current=a.getPackageManager().getPackageInfo(a.getPackageName(),0).versionName;}
        catch(android.content.pm.PackageManager.NameNotFoundException impossible){throw new IllegalStateException(impossible);}
        LinearLayout row=new LinearLayout(a);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(ui.dp(4),0,ui.dp(4),0);
        TextView label=new TextView(a);
        Shell.type(label,14,ui.ink);
        label.setText("当前版本  "+current);
        row.addView(label,new LinearLayout.LayoutParams(0,-2,1));
        Button check=new Button(a);
        check.setText("检查更新");check.setTextSize(14);check.setTextColor(ui.primary);
        check.setBackground(ui.shape(ui.pill,24));
        row.addView(check,ui.dp(112),ui.dp(48));
        panel.addView(row,4,new LinearLayout.LayoutParams(-1,ui.dp(62)));
        check.setOnClickListener(v->{
            check.setEnabled(false);check.setText("检查中…");
            new Thread(()->{
                try{
                    Releases latest=Releases.fetch();
                    boolean newer=Releases.compare(latest.version,current)>0;
                    a.runOnUiThread(()->{
                        if(!restore(a,check))return;
                        if(!newer){
                            Toast.makeText(a,"已是最新版本 "+current,Toast.LENGTH_SHORT).show();return;
                        }
                        new AlertDialog.Builder(a)
                            .setTitle("发现新版本 "+latest.version+(latest.preview?"（测试版）":""))
                            .setMessage("当前版本 "+current+"\n\n"+latest.notes)
                            .setNegativeButton("稍后",null)
                            .setPositiveButton("下载 APK",(d,i)->open(a,latest.url)).show();
                    });
                }catch(Exception e){
                    a.runOnUiThread(()->{
                        if(!restore(a,check))return;
                        new AlertDialog.Builder(a).setTitle("暂时无法检查更新")
                            .setMessage("请稍后重试，或前往 GitHub 查看发布版本。")
                            .setNegativeButton("取消",null)
                            .setPositiveButton("查看发布页",(d,i)->open(a,Releases.PAGE)).show();
                    });
                }
            },"classflow-update").start();
        });
    }
    static boolean restore(Activity a,Button b){
        if(a.isFinishing() || a.isDestroyed())return false;
        b.setText("检查更新");b.setEnabled(true);return true;
    }
    static void open(Activity a,String url){
        try{a.startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse(url)));}
        catch(ActivityNotFoundException e){Toast.makeText(a,"没有可打开链接的浏览器",Toast.LENGTH_LONG).show();}
    }
}
