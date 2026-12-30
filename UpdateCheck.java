package com.hltz.classreminder;

import android.app.*;
import android.content.*;

import android.view.Gravity;
import android.widget.*;

final class UpdateCheck {
    static final String AUTO="autoCheckUpdates";
    private static boolean running,manual;
    private static Activity foreground;
    private static AlertDialog prompt;
    private static Releases waiting;
    private static boolean enabled(Activity a){return Shell.appearance(a).getBoolean(AUTO,true);}
    private static String version(Activity a){
        try{return a.getPackageManager().getPackageInfo(a.getPackageName(),0).versionName;}
        catch(android.content.pm.PackageManager.NameNotFoundException e){throw new IllegalStateException(e);}
    }
    static void resume(Activity a,boolean opening){
        foreground=a;
        if(waiting!=null){
            Releases latest=waiting;
            waiting=null;
            if(enabled(a))show(a,latest);
        }else if(opening && enabled(a) && prompt==null)start(a,false);
    }
    static void pause(Activity a){if(foreground==a)foreground=null;}
    static void destroy(Activity a){
        if(prompt!=null && prompt.getOwnerActivity()==a){prompt.dismiss();prompt=null;}
    }
    static void install(Shell ui,LinearLayout panel){
        Activity a=ui.a;
        String current=version(a);
        Switch toggle=new Switch(a);
        toggle.setText("打开应用时自动检查更新");
        toggle.setTextColor(ui.ink);toggle.setTextSize(15);
        toggle.setMinimumHeight(ui.dp(56));toggle.setSwitchPadding(ui.dp(12));
        toggle.setPadding(ui.dp(4),0,ui.dp(4),0);
        toggle.setChecked(enabled(a));
        toggle.setOnCheckedChangeListener((v,checked)->{
            Shell.appearance(a).edit().putBoolean(AUTO,checked).apply();
            if(!checked)waiting=null;
        });
        panel.addView(toggle,4,new LinearLayout.LayoutParams(-1,-2));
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
        panel.addView(row,5,new LinearLayout.LayoutParams(-1,ui.dp(62)));
        check.setOnClickListener(v->start(a,true));
    }
    private static void start(Activity a,boolean explicit){
        if(explicit && !manual)Toast.makeText(a,"正在检查更新…",Toast.LENGTH_SHORT).show();
        manual|=explicit;
        if(running)return;
        running=true;
        new Thread(()->{
            Releases result;
            try{result=Releases.fetch();}catch(Exception e){result=null;}
            Releases latest=result;
            a.runOnUiThread(()->finish(a,latest));
        },"classflow-update").start();
    }
    private static void finish(Activity source,Releases latest){
        running=false;
        boolean explicit=manual;
        manual=false;
        if(!explicit && !enabled(source))return;
        Activity a=foreground;
        if(latest!=null && Releases.compare(latest.version,version(source))>0){
            if(a==null || a.isFinishing() || a.isDestroyed())waiting=latest;
            else show(a,latest);
            return;
        }
        if(!explicit || a==null || a.isFinishing() || a.isDestroyed())return;
        if(latest!=null){
            Toast.makeText(a,"已是最新版本 "+version(a),Toast.LENGTH_SHORT).show();
        }else{
            new AlertDialog.Builder(a).setTitle("暂时无法检查更新")
                .setMessage("请检查网络连接后重试。")
                .setNegativeButton("取消",null)
                .setPositiveButton("重试",(d,i)->start(a,true)).show();
        }
    }
    private static void show(Activity a,Releases latest){
        if(prompt!=null)return;
        prompt=new AlertDialog.Builder(a)
            .setTitle("发现新版本 "+latest.version+(latest.preview?"（测试版）":""))
            .setMessage("当前版本 "+version(a)+"\n\n"+latest.notes)
            .setNegativeButton("稍后",null)
            .setPositiveButton("立即下载",(d,i)->DownloadActivity.launch(a,latest)).create();
        prompt.setOwnerActivity(a);
        prompt.setOnDismissListener(d->{if(prompt==d)prompt=null;});
        prompt.show();
    }
}
