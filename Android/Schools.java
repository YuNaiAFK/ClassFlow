package com.hltz.classreminder;

import android.content.*;
import android.app.*;
import android.widget.*;
import android.view.*;
import java.util.*;

public final class Schools {
    static final String HSTC="hstc", ORIGINAL="hltz", LAN="campus122";
    static final String[] IDS={ORIGINAL,HSTC,LAN,"nepu","hfzy","custom"};
    static final String[] NAMES={"华立教务 · www.hltz.net","韩山师范学院 · jwgl.hstc.edu.cn","广州东华职业学院 · 10.10.0.122","东北石油大学 · WebVPN","合肥职业技术学院 · WebVPN","自定义教务网址"};
    static SharedPreferences prefs(Context c){return PrivateStore.get(c);}
    static int selected(SharedPreferences p){
        String id=p.getString("school",p.contains("lastSync")||!p.getString("account","").isEmpty()||p.contains("grades.v1")?ORIGINAL:"custom");
        return Math.max(0,Arrays.asList(IDS).indexOf(id));
    }
    public static int school(Context c){return selected(prefs(c));}
    static boolean web(Context c){return CampusClient.isWeb(school(c));}
    public static void syncFailure(Activity host,Exception failure){
        UpdateCheck.failure(host,Feedback.Operation.SEMESTER,failure);
    }
    public static void gradeFailure(ContextWrapper panel,Exception failure){
        UpdateCheck.failure((Activity)panel.getBaseContext(),Feedback.Operation.GRADES,failure);
    }
    static void confirmOwner(MainActivity host,WebResult result,boolean auto,Runnable apply){
        SharedPreferences p=prefs(host);
        String previous=p.getString("webOwner","");
        if(!AccountPanel.signedIn(p)||result.sameOwner(previous)){apply.run();return;}
        if(auto||(!previous.isEmpty()&&!result.owner.isEmpty())){
            Feedback.record(Feedback.Operation.WEB,new java.io.IOException("请重新确认网页账号"));
            Toast.makeText(host,auto?"请手动刷新并确认网页账号":"网页账号已变化，请先退出登录。已保留本地数据。",Toast.LENGTH_LONG).show();
            return;
        }
        new AlertDialog.Builder(host).setTitle("确认网页账号").setMessage(WebResult.CONFIRM)
            .setNegativeButton("取消",null).setPositiveButton("是同一账号",(d,i)->apply.run()).show();
    }
    static void openWeb(Context context){sync((MainActivity)context,null);}
    static void sync(MainActivity host,ScoreFilter filter){
        int school=school(host);
        if(!CampusClient.isWeb(school)||!PrivateStore.ready(host))return;
        if(WeekRefresh.instance.busy){Toast.makeText(host,"正在刷新课表，请稍后再试",Toast.LENGTH_SHORT).show();return;}
        if(school==CampusClient.CUSTOM&&!AccountPanel.signedIn(prefs(host))){
            configure(host,filter);return;
        }
        begin(host,filter,school,false);
    }
    private static void configure(MainActivity host,ScoreFilter filter){
        SharedPreferences saved=prefs(host);
        boolean active=AccountPanel.signedIn(saved);
        EditText address=new EditText(host);
        address.setSingleLine();address.setHint("https://jw.example.edu.cn/");
        address.setInputType(android.text.InputType.TYPE_CLASS_TEXT|android.text.InputType.TYPE_TEXT_VARIATION_URI);
        address.setText(saved.getString("siteHome",""));
        address.setEnabled(!active);
        LinearLayout form=new LinearLayout(host);form.setOrientation(LinearLayout.VERTICAL);
        int pad=(int)(22*host.getResources().getDisplayMetrics().density);
        form.setPadding(pad,0,pad,0);form.addView(address);
        CheckBox manual=new CheckBox(host);manual.setText("手动指定 WebVPN 网址");
        EditText vpn=new EditText(host);vpn.setSingleLine();vpn.setHint("https://webvpn.example.edu.cn/");
        vpn.setInputType(address.getInputType());vpn.setText(saved.getString("vpnHome",""));
        manual.setChecked(vpn.length()>0);vpn.setVisibility(manual.isChecked()?View.VISIBLE:View.GONE);
        manual.setOnCheckedChangeListener((b,on)->vpn.setVisibility(on?View.VISIBLE:View.GONE));
        form.addView(manual);form.addView(vpn);
        AlertDialog dialog=new AlertDialog.Builder(host).setTitle("教务系统网址")
            .setMessage("默认自动识别校内 WebVPN。请填写登录前的 HTTPS 网址，不含参数。仅在校方网页登录。")
            .setView(form).setNegativeButton("取消",null).setPositiveButton("打开登录页",null).show();
        dialog.getButton(-1).setOnClickListener(v->{
            String home;
            try{home=CampusClient.address(address.getText().toString());}
            catch(IllegalArgumentException e){address.setError("请输入有效的 HTTPS 网址，不含参数或片段");return;}
            String entry;
            try{entry=manual.isChecked()?CampusClient.address(vpn.getText().toString()):"";}
            catch(IllegalArgumentException e){vpn.setError("请输入有效的 WebVPN HTTPS 网址");return;}
            if(home.equals(entry)){vpn.setError("两个网址相同，请使用自动识别");return;}
            boolean changed=!home.equals(saved.getString("siteHome",""));
            if(!saved.edit().putString("siteHome",home).putString("vpnHome",entry).commit()){
                UpdateCheck.failure(host,Feedback.Operation.LOGIN,new java.io.IOException("本地保存失败"));return;
            }
            dialog.dismiss();
            if(changed)clearWebSession();
            begin(host,filter,CampusClient.CUSTOM,!entry.isEmpty());
        });
    }
    private static void begin(MainActivity host,ScoreFilter filter,int school,boolean preferGateway){
        WeekRefresh.fullSyncStarted();
        int ticket=WeekRefresh.instance.generation;
        new Thread(()->{
            try{
                WebResult result=HualiWeb.request("all",school,null,false,preferGateway);
                boolean schedule=!result.main.isEmpty();
                ScheduleParser.KbResult kb=schedule?ScheduleParser.parseKbHtml(result.html):null;
                List<WeekInfo> weeks=schedule?ScheduleParser.extractWeeks(result.main):null;
                String marker=result.owner.isEmpty()?prefs(host).getString("webOwner",""):result.owner;
                ScoreSnapshot grades=result.grades.isEmpty()?ScoreSnapshot.read(owner(prefs(host)),prefs(host).getString("grades.v1",null))
                    :new ScoreSnapshot(System.currentTimeMillis(),result.grades);
                String snapshot=grades==null?null:grades.encode("web:"+IDS[school]+marker);
                host.runOnUiThread(()->{
                    if(host.isFinishing()||host.isDestroyed()||school!=school(host))return;
                    if(ticket!=WeekRefresh.instance.generation)return;
                    confirmOwner(host,result,false,()->{
                        if(ticket!=WeekRefresh.instance.generation||host.isDestroyed())return;
                        SharedPreferences.Editor session=prefs(host).edit().putString("webOwner",marker);
                        if(snapshot!=null)session.putString("grades.v1",snapshot);
                        session.apply();
                        if(schedule){
                            Store db=new Store(host);
                            db.saveWeeks(weeks);db.setSemesterStart(weeks.get(0).date);
                            db.setXnxq(ScheduleParser.extractXnxq(result.main));
                            db.saveKbMeta(kb.rows,kb.remark);db.saveCourses(kb.courses);
                            db.setLastSync(new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm",Locale.CHINA).format(new Date()));
                        }
                        String message=result.summary();
                        if(result.incomplete()){
                            Feedback.record(Feedback.Operation.WEB,new java.io.IOException("未读取到完整课表和成绩"));
                            message+="，可在问题反馈发送匿名日志给开发者";
                        }
                        if(schedule)try{ReminderScheduler.scheduleAll(host);Rain.refresh();}catch(RuntimeException e){message+="，请重新设置提醒";}
                        Toast.makeText(host,message,Toast.LENGTH_LONG).show();
                        host.getIntent().putExtra("showImportedGrades",filter!=null||!schedule);
                        host.recreate();
                    });
                });
            }catch(Exception failure){
                UpdateCheck.failure(host,Feedback.Operation.WEB,failure);
                host.runOnUiThread(()->{
                    if(!host.isDestroyed())Toast.makeText(host,"未完成网页同步，已保留原数据",Toast.LENGTH_LONG).show();
                });
            }
        },"webvpn-sync").start();
    }
    static Button webButton(Shell ui){
        Button b=new Button(ui.a);ui.style(b);b.setText("登录并同步课表和成绩");
        b.setOnClickListener(v->openWeb(ui.a));return b;
    }
    static String owner(SharedPreferences p){
        if(CampusClient.isWeb(selected(p)))return "web:"+IDS[selected(p)]+p.getString("webOwner","");
        return p.getBoolean("portalImported",false)?p.getString("portalProfile",""):p.getString("account","");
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
        if(active&&current==CampusClient.CUSTOM){
            picker.setText("教务网址与 WebVPN  ›");
            picker.setOnClickListener(v->{if(!WeekRefresh.instance.busy)configure(host,null);});
        }
        if(!active)picker.setOnClickListener(v->{
            if(!host.btnSync.isEnabled()){Toast.makeText(host,"请等待同步完成",Toast.LENGTH_SHORT).show();return;}
            new AlertDialog.Builder(host).setTitle("选择学校").setSingleChoiceItems(NAMES,current,(dialog,index)->{
                dialog.dismiss();
                if(index==current)return;
                if(AccountPanel.signedIn(p))return;
                AccountPanel.begin(null);
                WeekRefresh.fullSyncStarted();
                SharedPreferences.Editor edit=p.edit().putString("school",IDS[index]);
                Feedback.clear();edit.remove("vpnHome").remove("siteHome").remove("webOwner");
                if(portal)clearWebSession();
                edit.remove("portalProfile").remove("portalImported");
                for(String key:new String[]{"lastSync","semesterStart","sjms","xnxq","weeks","courses","kb_rows","kb_remark"})edit.remove(key);
                edit.remove("account").remove("password").remove("grades.v1").remove("authenticated").apply();
                host.getIntent().putExtra("reopenAppearance",true);
                host.recreate();
            }).setNegativeButton("取消",null).show();
        });
        if(!portal)return;
        TextView hint=new TextView(host);
        Shell.type(hint,14,ui.ink);
        hint.setText(current==2?"请先连接东华校园网。仅在教务入口跳转至 HTTPS 登录页后提交密码。":"智慧韩园支持网页扫码登录，不会自动同步。也可在下方尝试教务账号登录。");
        hint.setPadding(ui.dp(6),ui.dp(12),ui.dp(6),ui.dp(8));
        panel.addView(hint,2);
        if(current==1){
            Button b=new Button(host);ui.style(b);b.setText("智慧韩园 · 统一身份认证");
            b.setOnClickListener(v->HualiWeb.hanshan(host));
            panel.addView(b,3,new LinearLayout.LayoutParams(-1,-2));
        }
        if(web(host)){
            hint.setText(current==CampusClient.CUSTOM?CampusClient.GUIDE:CampusClient.WEBVPN_HINT+" 将保留网页会话以便刷新。换账号请先退出登录。");
            panel.getChildAt(panel.indexOfChild(host.btnSync)+1).setVisibility(View.GONE);
            host.btnSync.setVisibility(View.GONE);
            panel.addView(webButton(ui),3,new LinearLayout.LayoutParams(-1,-2));
        }
    }
    static void clearWebSession(){
        android.webkit.CookieManager.getInstance().removeAllCookies(null);
        android.webkit.WebStorage.getInstance().deleteAllData();
    }
}
