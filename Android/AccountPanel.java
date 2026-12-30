package com.hltz.classreminder;

import android.app.*;
import android.content.*;
import android.view.*;
import android.widget.*;
import java.lang.ref.WeakReference;

public final class AccountPanel {
    private static WeakReference<Object> request=new WeakReference<>(null);
    private final MainActivity host;
    private final SharedPreferences prefs;
    private final View[] fields;
    private final LinearLayout session;

    private static SharedPreferences store(Context c){
        return PrivateStore.get(c);
    }
    static boolean signedIn(SharedPreferences p){
        if(CampusClient.isWeb(Schools.selected(p)))return p.contains("lastSync")||p.contains("grades.v1");
        return !p.getString("account","").isEmpty() && !p.getString("password","").isEmpty()
            && p.getBoolean("authenticated",!p.getString("lastSync","").isEmpty());
    }
    AccountPanel(Shell ui,LinearLayout settings){
        host=(MainActivity)ui.a;
        prefs=store(host);
        int user=settings.indexOfChild(host.etAccount),pass=settings.indexOfChild(host.etPassword);
        fields=new View[]{settings.getChildAt(user-1),host.etAccount,settings.getChildAt(pass-1),host.etPassword};
        host.etAccount.setSaveEnabled(false);
        host.etPassword.setSaveEnabled(false);
        session=new LinearLayout(host);
        session.setGravity(Gravity.CENTER_VERTICAL);
        session.setPadding(ui.dp(12),ui.dp(6),ui.dp(6),ui.dp(6));
        session.setBackground(ui.shape(ui.surface,18));
        TextView state=new TextView(host);
        Shell.type(state,15,ui.ink);state.setText("教务系统已登录");
        session.addView(state,new LinearLayout.LayoutParams(0,-2,1));
        Button logout=new Button(host);
        logout.setText("退出登录");logout.setTextSize(14);
        logout.setBackground(ui.shape(ui.pill,24));logout.setTextColor(ui.primary);
        logout.setOnClickListener(v->confirm());
        session.addView(logout,ui.dp(100),ui.dp(48));
        settings.addView(session,user-1,new LinearLayout.LayoutParams(-1,-2));

        display();
        Schools.install(ui,settings);
    }
    private void display(){
        boolean active=signedIn(prefs);
        if(active){
            host.etAccount.setText("");host.etPassword.setText("");
            if(host.etPassword.isAttachedToWindow())((android.view.inputmethod.InputMethodManager)host.getSystemService(Context.INPUT_METHOD_SERVICE))
                .hideSoftInputFromWindow(host.etPassword.getWindowToken(),0);
        }
        for(View v:fields)v.setVisibility(active||Schools.web(host)?View.GONE:View.VISIBLE);
        session.setVisibility(active?View.VISIBLE:View.GONE);
    }
    public static void begin(Object job){request=new WeakReference<>(job);}
    public static boolean current(Object job){return request.get()==job;}
    public static void authenticated(MainActivity a,Object job,String user,String password){
        a.runOnUiThread(()->{
            if(!current(job))return;
            SharedPreferences p=store(a);
            SharedPreferences.Editor edit=p.edit();
            if(!user.equals(p.getString("account","")))edit.remove("grades.v1");
            edit.remove("portalImported").remove("portalProfile");
            edit.putString("account",user).putString("password",password).putBoolean("authenticated",true).apply();
            MainActivity visible=WeekRefresh.instance.screen;
            if(visible!=null && visible.accountPanel!=null)visible.accountPanel.display();
            else a.accountPanel.display();
        });
    }
    private void confirm(){
        new AlertDialog.Builder(host).setTitle("退出登录？")
            .setMessage("将清除本机保存的教务账号、密码、课表和成绩缓存，停止原账号的课程提醒。外观和显示设置会保留。")
            .setNegativeButton("取消",null).setPositiveButton("退出登录",(d,i)->logout()).show();
    }
    private void logout(){
        if(!PrivateStore.ready(host))return;
        request.clear();Feedback.clear();
        WeekRefresh.fullSyncStarted();
        if(Schools.school(host)!=0)Schools.clearWebSession();
        SharedPreferences.Editor edit=prefs.edit();
        edit.remove("vpnHome").remove("siteHome").remove("portalImported").remove("portalProfile").remove("webOwner").remove("school");
        for(String key:new String[]{"account","password","authenticated","lastSync","semesterStart","sjms","xnxq",
                "weeks","courses","kb_rows","kb_remark","grades.v1"})edit.remove(key);
        edit.putInt("alarmEpoch",prefs.getInt("alarmEpoch",0)+1).apply();
        java.net.CookieHandler jar=java.net.CookieHandler.getDefault();
        if(jar instanceof java.net.CookieManager)((java.net.CookieManager)jar).getCookieStore().removeAll();
        ClassTimes.renew(host,true);
        host.recreate();
    }
    public static void mark(Context c,Intent i){
        i.putExtra("scheduleFormat",2);
        i.putExtra("alarmEpoch",store(c).getInt("alarmEpoch",0));
    }
    public static boolean accept(Context c,Intent i){
        SharedPreferences p=store(c);
        return signedIn(p) && i.getIntExtra("scheduleFormat",0)==2 && i.getIntExtra("alarmEpoch",0)==p.getInt("alarmEpoch",0);
    }
}
