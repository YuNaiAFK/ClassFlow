package com.hltz.classreminder;

import android.app.*;
import android.content.*;

import android.view.Gravity;
import android.widget.*;

final class UpdateCheck {
    static final String AUTO="autoCheckUpdates";
    private static boolean running,manual;
    private static long nextAuto;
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
        LinearLayout feedback=new LinearLayout(a);
        feedback.setGravity(Gravity.CENTER_VERTICAL);
        feedback.setPadding(ui.dp(4),ui.dp(6),ui.dp(4),ui.dp(6));
        TextView hint=new TextView(a);
        Shell.type(hint,13,ui.ink);hint.setText(Feedback.HINT);
        hint.setPadding(0,0,ui.dp(10),0);
        feedback.addView(hint,new LinearLayout.LayoutParams(0,-2,1));
        Button report=new Button(a);
        report.setText("问题反馈");report.setTextSize(14);report.setTextColor(ui.primary);
        report.setBackground(ui.shape(ui.pill,24));
        feedback.addView(report,ui.dp(112),ui.dp(48));
        panel.addView(feedback,6,new LinearLayout.LayoutParams(-1,-2));
        report.setOnClickListener(v->{
            Feedback.Log[] logs=Feedback.history();
            if(logs.length==0){report(a,null);return;}
            String[] choices=new String[logs.length+1];choices[0]="普通反馈";
            for(int i=0;i<logs.length;i++)choices[i+1]=logs[i].toString();
            new AlertDialog.Builder(a).setTitle("问题反馈 · 最近错误在前")
                .setItems(choices,(d,i)->report(a,i==0?null:logs[i-1])).show();
        });
    }
    static void failure(Activity a,Feedback.Operation op,Throwable error){
        Feedback.Log log=Feedback.record(op,error);
        if(log!=null)a.runOnUiThread(()->{
            if(!a.isFinishing()&&!a.isDestroyed())report(a,log);
        });
    }
    private static void report(Activity a,Feedback.Log log){
        String v="Android "+version(a);
        String link=log==null?Feedback.link(v):log.link(v);
        new AlertDialog.Builder(a).setTitle(log==null?"问题反馈":"操作失败 · 匿名日志").setMessage(log==null?Feedback.NOTICE:log.preview(v)+Feedback.HELP)
            .setNegativeButton("取消",null)
            .setNeutralButton(log==null?"复制链接":"复制日志",(d,i)->{
                if(log==null){copyFeedback(a,link);return;}
                ClipboardManager cb=(ClipboardManager)a.getSystemService(Context.CLIPBOARD_SERVICE);
                cb.setPrimaryClip(ClipData.newPlainText("匿名日志",log.preview(v)));
                Toast.makeText(a,"已复制匿名日志",Toast.LENGTH_SHORT).show();
            })
            .setPositiveButton("前往 GitHub",(d,i)->{
                try{a.startActivity(new Intent(Intent.ACTION_VIEW,android.net.Uri.parse(link)));}
                catch(ActivityNotFoundException | SecurityException ex){copyFeedback(a,link);}
            }).show();
    }
    private static void copyFeedback(Activity a,String link){
        ClipboardManager clipboard=(ClipboardManager)a.getSystemService(Context.CLIPBOARD_SERVICE);
        clipboard.setPrimaryClip(ClipData.newPlainText("课表通反馈",link));
        Toast.makeText(a,"已复制反馈链接，请在浏览器中打开",Toast.LENGTH_LONG).show();
    }
    private static void start(Activity a,boolean explicit){
        if(explicit && !manual)Toast.makeText(a,"正在检查更新…",Toast.LENGTH_SHORT).show();
        manual|=explicit;
        if(running)return;
        if(!explicit && android.os.SystemClock.elapsedRealtime()<nextAuto)return;
        running=true;
        String current=version(a);
        new Thread(()->{
            Releases result;
            try{result=Releases.fetch(current);}catch(Exception e){result=null;}
            Releases latest=result;
            a.runOnUiThread(()->finish(a,latest));
        },"classflow-update").start();
    }
    private static void finish(Activity source,Releases latest){
        running=false;
        nextAuto=android.os.SystemClock.elapsedRealtime()+(latest==null?60000:900000);
        android.util.Log.i("ClassFlowUpdate", (Releases.limited()?"API limited; ":"")+
            (latest==null?"check failed":"stable "+latest.version));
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
                .setMessage(Releases.limited()?"GitHub 检查次数已达上限，备用页面也暂时无法访问。请稍后重试。":"无法获取 GitHub 正式版信息，请检查网络连接后重试。")
                .setNegativeButton("取消",null)
                .setPositiveButton("重试",(d,i)->start(a,true)).show();
        }
    }
    private static void show(Activity a,Releases latest){
        if(prompt!=null)return;
        prompt=new AlertDialog.Builder(a)
            .setTitle("发现新版本 "+latest.version)
            .setMessage("当前版本 "+version(a)+"\n\n"+latest.notes)
            .setNegativeButton("稍后",null)
            .setPositiveButton("立即下载",(d,i)->DownloadActivity.launch(a,latest)).create();
        prompt.setOwnerActivity(a);
        prompt.setOnDismissListener(d->{if(prompt==d)prompt=null;});
        prompt.show();
    }
}
