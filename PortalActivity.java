package com.hltz.classreminder;

import android.app.*;
import android.content.*;
import android.net.Uri;
import android.os.Bundle;
import android.webkit.*;
import android.widget.*;
import java.io.*;
import java.util.*;
import java.text.SimpleDateFormat;
import org.json.*;

public final class PortalActivity extends Activity {
    private WebView web;
    private TextView note;
    private boolean grades,local;
    private SharedPreferences prefs;
    private String owner;
    static void open(Activity a,boolean grades){
        Intent intent=new Intent(a,PortalActivity.class).putExtra("grades",grades);
        if(!Schools.local(a)){a.startActivity(intent);return;}
        new AlertDialog.Builder(a).setTitle("打开广州东华职业学院？")
            .setMessage("10.10.0.122 使用未加密的 HTTP，登录信息可能被截获。不同网络上的同一地址可能指向不同网站。请先确认已连接本校网络，且地址与学校公布的一致。")
            .setNegativeButton("取消",null).setPositiveButton("确认打开",(d,i)->a.startActivity(intent)).show();
    }
    static void clearSession(){
        CookieManager.getInstance().removeAllCookies(null);
        WebStorage.getInstance().deleteAllData();
    }
    private boolean allowed(Uri u){
        String h=u.getHost();
        if(local)return "http".equals(u.getScheme()) && "10.10.0.122".equals(u.getAuthority())
            && ("/jsxsd".equals(u.getPath()) || u.getPath().startsWith("/jsxsd/"));
        return "https".equals(u.getScheme()) && h!=null && h.endsWith(".hstc.edu.cn")
            && (u.getPort()==-1 || u.getPort()==443);
    }
    public void onCreate(Bundle b){
        Shell.applyTheme(this);
        super.onCreate(b);
        prefs=Schools.prefs(this);owner=Schools.owner(prefs);
        if(!Schools.portal(this)||owner.isEmpty()){finish();return;}
        local=Schools.local(this);
        grades=getIntent().getBooleanExtra("grades",false);
        Shell ui=new Shell(this,Shell.isDark(this));
        LinearLayout root=ui.column(),bar=new LinearLayout(this);
        root.setBackgroundColor(ui.bg);
        int pad=ui.dp(12);
        note=new TextView(this);Shell.type(note,14,ui.ink);
        note.setPadding(pad,pad,pad,pad);
        root.addView(note);
        web=new WebView(this);
        root.addView(web,new LinearLayout.LayoutParams(-1,0,1));
        Button back=new Button(this),reload=new Button(this),save=new Button(this);
        back.setText("返回");reload.setText("重载");save.setText(grades?"导入成绩":"导入课表");
        for(Button v:new Button[]{back,reload,save}){
            ui.style(v);bar.addView(v,new LinearLayout.LayoutParams(0,ui.dp(48),v==save?2:1));
        }
        bar.setPadding(pad,pad,pad,pad);root.addView(bar);setContentView(root);
        back.setOnClickListener(v->finish());reload.setOnClickListener(v->web.reload());
        save.setOnClickListener(v->readTable());
        WebSettings s=web.getSettings();
        s.setAllowFileAccess(false);s.setAllowContentAccess(false);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        s.setJavaScriptEnabled(true);s.setDomStorageEnabled(true);
        s.setBuiltInZoomControls(true);s.setDisplayZoomControls(false);
        s.setUseWideViewPort(true);s.setLoadWithOverviewMode(true);
        web.setWebViewClient(new WebViewClient(){
            public boolean shouldOverrideUrlLoading(WebView w,WebResourceRequest r){
                if(!r.isForMainFrame()||allowed(r.getUrl()))return false;
                note.setText("已阻止跳转到所选教务系统以外的网页");return true;
            }
            public void onPageStarted(WebView w,String url,android.graphics.Bitmap icon){
                Uri u=Uri.parse(url);
                if(!allowed(u)){w.stopLoading();note.setText("无法打开非校方页面");return;}
                note.setText(u.getHost()+"\n登录后"+(grades?"查询全部学期成绩，再点导入成绩。":"打开学期课表，再点导入课表。"));
            }
            public void onReceivedHttpError(WebView w,WebResourceRequest r,WebResourceResponse resp){
                if(r.isForMainFrame())note.setText("教务网页返回 HTTP "+resp.getStatusCode()+"，请稍后重载。");
            }
            public void onReceivedError(WebView w,WebResourceRequest r,WebResourceError e){
                if(r.isForMainFrame())note.setText("教务网页加载失败，请检查校园网连接后重载。");
            }
        });
        web.loadUrl(local?Schools.LOCAL+"/jsxsd":"https://jwgl.hstc.edu.cn/");
    }
    private void readTable(){
        try(Scanner sc=new Scanner(getAssets().open("portal.js"),"UTF-8")){
            String origin=local?Schools.LOCAL:"https://jwgl.hstc.edu.cn";
            String script=sc.useDelimiter("\\A").next();
            web.evaluateJavascript(script+"("+grades+","+JSONObject.quote(origin)+")",data->{
                if(isFinishing()||isDestroyed())return;
                try{
                    JSONArray tables=new JSONArray(data);
                    if(grades){
                        List<Score> rows=PortalTables.grades(tables);
                        if(ScoreSnapshot.usable(rows)){
                            String json=new ScoreSnapshot(System.currentTimeMillis(),rows).encode(owner);
                            confirm(rows.size()+" 条成绩",rows.get(0).name,()->complete(prefs.edit().putString("grades.v1",json)));
                            return;
                        }
                    }else{
                        List<Course> list=PortalTables.courses(tables);
                        if(!list.isEmpty()){
                            confirm(list.size()+" 条排课",list.get(0).name,()->chooseStart(list));return;
                        }
                    }
                }catch(JSONException | IllegalArgumentException ex){ /* Unsupported page */ }
                note.setText("未识别到"+(grades?"成绩表":"含节次和周次的课表")+"，请打开完整表格。原数据未变。");
            });
        }catch(IOException ex){note.setText("无法加载导入组件");}
    }
    private void confirm(String count,String first,Runnable action){
        new AlertDialog.Builder(this).setTitle("识别到 "+count)
            .setMessage("首条："+first+"\n请核对账号和数量。仅导入当前页，替换本机的"+(grades?"全部成绩。":"原课表。"))
            .setNegativeButton("取消",null).setPositiveButton(grades?"导入":"选择开学日期",(d,i)->action.run()).show();
    }
    private void chooseStart(List<Course> list){
        Calendar c=Calendar.getInstance();
        SimpleDateFormat fmt=new SimpleDateFormat("yyyy-MM-dd",Locale.CHINA);
        try{c.setTime(fmt.parse(prefs.getString("semesterStart","")));}catch(java.text.ParseException ignored){}
        DatePickerDialog picker=new DatePickerDialog(this,(v,y,m,d)->{
            c.set(y,m,d);
            if(c.get(Calendar.DAY_OF_WEEK)!=Calendar.MONDAY){
                note.setText("请选择第一周的星期一");chooseStart(list);return;
            }
            if(!valid())return;
            int last=1,end=2;
            for(Course course:list){
                for(String n:course.weeks.replaceAll("[第周]","").split(","))last=Math.max(last,Integer.parseInt(n));
                end=Math.max(end,course.endSection);
            }
            List<WeekInfo> weeks=new ArrayList<>();
            for(int n=1;n<=last;n++){
                WeekInfo w=new WeekInfo();w.index=n;w.label="第"+n+"周";w.date=fmt.format(c.getTime());
                weeks.add(w);c.add(Calendar.DATE,7);
            }
            List<ScheduleParser.KbRow> rows=new ArrayList<>();
            for(int n=1;n<=end;n+=2){
                ScheduleParser.KbRow row=new ScheduleParser.KbRow();
                row.startSection=n;row.endSection=n+1;row.label=n+"-"+(n+1)+"节";rows.add(row);
            }
            int year=m>=7?y:y-1;
            Store db=new Store(this);
            db.setXnxq(year+"-"+(year+1)+(m>=7?"-1":"-2"));
            db.setSemesterStart(weeks.get(0).date);db.saveWeeks(weeks);db.saveKbMeta(rows,"");
            db.saveCourses(list);db.setLastSync(fmt.format(new Date()));complete(prefs.edit());
        },c.get(Calendar.YEAR),c.get(Calendar.MONTH),c.get(Calendar.DATE));
        picker.setTitle("本学期第一周的星期一");picker.show();
    }
    private boolean valid(){return Schools.portal(this)&&owner.equals(Schools.owner(prefs));}
    private void complete(SharedPreferences.Editor edit){
        if(!valid())return;
        edit.putBoolean("portalImported",true).apply();
        startActivity(new Intent(this,MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP)
            .putExtra("showImportedGrades",grades));
        finish();
    }
    public void onBackPressed(){if(web!=null && web.canGoBack())web.goBack();else super.onBackPressed();}
    protected void onDestroy(){if(web!=null)web.destroy();super.onDestroy();}
}
