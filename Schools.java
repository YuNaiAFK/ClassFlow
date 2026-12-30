package com.hltz.classreminder;

import android.content.*;
import android.app.*;
import android.widget.*;
import android.view.*;
import java.util.*;

final class Schools {
    static final String HSTC="hstc", ORIGINAL="hltz", LAN="campus122";
    static final String[] IDS={ORIGINAL,HSTC,LAN};
    static final String LOCAL="http://10.10.0.122";
    static final String[] NAMES={"华立教务 · www.hltz.net","韩山师范学院 · jwgl.hstc.edu.cn","广州东华职业学院 · 10.10.0.122"};
    static SharedPreferences prefs(Context c){return c.getSharedPreferences("class_reminder",0);}
    static int selected(SharedPreferences p){
        String id=p.getString("school",ORIGINAL);
        return LAN.equals(id)?2:HSTC.equals(id)?1:0;
    }
    static boolean local(Context c){return selected(prefs(c))==2;}
    static boolean portal(SharedPreferences p){return selected(p)!=0;}
    static boolean portal(Context c){return portal(prefs(c));}
    static String label(Context c){return local(c)?"广州东华职业学院":"韩师教务";}
    static String owner(SharedPreferences p){
        return portal(p)?p.getString("portalProfile",""):p.getString("account","");
    }
    static void install(Shell ui,LinearLayout panel){
        MainActivity host=(MainActivity)ui.a;
        SharedPreferences p=prefs(host);
        int current=selected(p);
        boolean portal=current!=0;
        boolean active=AccountPanel.signedIn(p);
        TextView caption=new TextView(host);
        Shell.type(caption,14,ui.ink);caption.setText("学校");
        caption.setPadding(ui.dp(6),ui.dp(8),0,ui.dp(8));
        panel.addView(caption,0);
        TextView picker=new TextView(host);
        Shell.type(picker,15,ui.primary);
        picker.setGravity(Gravity.CENTER_VERTICAL);
        picker.setBackground(ui.shape(ui.pill,20));
        picker.setPadding(ui.dp(14),ui.dp(12),ui.dp(14),ui.dp(12));
        picker.setMinimumHeight(ui.dp(48));
        picker.setText(NAMES[current]+(active?"":"  ▾"));
        panel.addView(picker,1,new LinearLayout.LayoutParams(-1,-2));
        if(!active)picker.setOnClickListener(v->{
            if(!host.btnSync.isEnabled()){Toast.makeText(host,"请等待同步完成",Toast.LENGTH_SHORT).show();return;}
            new AlertDialog.Builder(host).setTitle("选择学校").setSingleChoiceItems(NAMES,current,(dialog,index)->{
                dialog.dismiss();
                if(index==current)return;
                if(AccountPanel.signedIn(p))return;
                AccountPanel.begin(null);
                WeekRefresh.fullSyncStarted();
                SharedPreferences.Editor edit=p.edit().putString("school",IDS[index]);
                if(portal)PortalActivity.clearSession();
                if(index!=0)edit.putString("portalProfile",UUID.randomUUID().toString());
                else edit.remove("portalProfile");
                edit.remove("portalImported");
                edit.remove("account").remove("password").remove("grades.v1").remove("authenticated").apply();
                host.getIntent().putExtra("reopenAppearance",true);
                host.recreate();
            }).setNegativeButton("取消",null).show();
        });
        if(!portal)return;
        panel.getChildAt(panel.indexOfChild(host.btnSync)+1).setVisibility(View.GONE);
        if(!active)host.btnSync.setVisibility(View.GONE);
        host.btnSync.setText("打开"+label(host)+" · 同步课表");
        host.btnSync.setOnClickListener(v->PortalActivity.open(host,false));
        TextView hint=new TextView(host);
        Shell.type(hint,14,ui.ink);
        hint.setText("在学校网页中登录，打开学期课表或成绩表，再点下方的导入按钮。课表通不读取网页登录密码。暂不支持自动刷新和上课提醒。");
        hint.setPadding(ui.dp(6),ui.dp(12),ui.dp(6),ui.dp(8));
        panel.addView(hint,2);
        Button enter=new Button(host);ui.style(enter);
        enter.setText("登录"+label(host));
        enter.setOnClickListener(v->PortalActivity.open(host,false));
        panel.addView(enter,3,new LinearLayout.LayoutParams(-1,ui.dp(48)));
        if(active)enter.setVisibility(View.GONE);
    }
}
