package com.hltz.classreminder;
import android.app.*;
import android.os.Bundle;
import android.widget.Toast;
import android.view.View;
import android.view.animation.*;
import java.lang.ref.WeakReference;
import java.util.*;

public final class WeekRefresh implements Application.ActivityLifecycleCallbacks {
    static final WeekRefresh instance=new WeekRefresh();
    static final String AUTO="autoRefreshWeek";
    static boolean autoEnabled(Activity a){return Shell.appearance(a).getBoolean(AUTO,true);}
    private WeakReference<View> icon=new WeakReference<>(null);
    void bind(View view){
        View old=icon.get();
        if(old!=null)old.clearAnimation();
        icon=new WeakReference<>(view);
        setBusy(busy);
    }
    private void setBusy(boolean running){
        busy=running;
        View view=icon.get();
        if(view==null)return;
        view.clearAnimation();
        view.setEnabled(!running);
        view.setContentDescription(running?"正在刷新课表":"刷新课表");
        if(!running)return;
        RotateAnimation spin=new RotateAnimation(0,360,Animation.RELATIVE_TO_SELF,0.5f,Animation.RELATIVE_TO_SELF,0.5f);
        spin.setDuration(900);
        spin.setRepeatCount(Animation.INFINITE);
        spin.setInterpolator(new LinearInterpolator());
        view.startAnimation(spin);
    }
    int visible, generation;
    boolean pending=true, busy;
    MainActivity screen;

    public void onActivityStarted(Activity a){
        visible++;
        if(a instanceof MainActivity)screen=(MainActivity)a;
    }
    public void onActivityResumed(Activity a){
        if(a==screen&&!PrivateStore.available()){
            if(pending)PrivateStore.recover(a);
            pending=false;return;
        }
        if(a==screen)UpdateCheck.resume(a,pending);
        if(pending && a==screen){
            pending=false;
            if(PrivateStore.available()&&autoEnabled(screen))refresh(screen,false);
        }
    }
    public void onActivityStopped(Activity a){
        if(--visible==0 && !a.isChangingConfigurations())pending=true;
    }
    public void onActivityCreated(Activity a,Bundle b){}
    public void onActivityDestroyed(Activity a){HualiWeb.destroy(a);UpdateCheck.destroy(a);if(screen==a)screen=null;}
    public void onActivityPaused(Activity a){UpdateCheck.pause(a);}
    public void onActivitySaveInstanceState(Activity a,Bundle b){}
    public static void fullSyncStarted(){instance.generation++;instance.setBusy(false);}
    void notice(boolean manual,String text){
        if(manual && screen!=null && !screen.isFinishing())Toast.makeText(screen,text,Toast.LENGTH_SHORT).show();
    }
    void refresh(MainActivity a,boolean manual){
        if(!PrivateStore.ready(a))return;
        boolean vpn=Schools.web(a);
        if(busy || !a.btnSync.isEnabled()){notice(manual,"正在同步课表");return;}
        Store db=new Store(a.getApplicationContext());
        List<WeekInfo> weeks=db.loadWeeks();
        String user=db.account(), password=db.password(), term=db.xnxq(), sjms=db.sjms();
        if((!vpn&&(user.isEmpty()||password.isEmpty()||sjms.isEmpty()))||term.isEmpty()||weeks.isEmpty()){
            notice(manual,"请先在设置中保存并同步课表");return;
        }
        if(vpn&&!manual&&Schools.prefs(a).getString("webOwner","").isEmpty()){
            Toast.makeText(a,"无法自动核对网页账号，请手动刷新",Toast.LENGTH_SHORT).show();return;
        }
        int week=WeekData.target(weeks,a.selectedWeek,new Date());
        if(week==0){notice(manual,"请先选择要刷新的周次");return;}
        String date=weeks.get(week-1).date;
        int ticket=++generation;
        setBusy(true);
        notice(manual,"正在刷新第"+week+"周");
        int school=Schools.school(a);
        new Thread(()->{
            try{
                WebResult web=vpn?HualiWeb.request(date,school,null,!manual):null;
                String html;
                if(vpn){
                    List<WeekInfo> fresh=ScheduleParser.extractWeeks(web.main);
                    if(!term.equals(ScheduleParser.extractXnxq(web.main))||fresh.size()!=weeks.size()
                        ||!date.equals(fresh.get(week-1).date))throw new IllegalArgumentException();
                    html=web.html;
                }else{
                    SchoolClient client=new SchoolClient(school);
                    client.login(user,password);
                    if(!manual&&client.browserSync())throw new java.io.IOException("需要网页验证，请手动刷新");
                    html=client.fetchKbHtml(sjms,term,date);
                }
                ScheduleParser.KbResult page=ScheduleParser.parseKbHtml(html);
                if(page.rows.isEmpty() && page.courses.isEmpty() ||
                   page.courses.isEmpty() && html.contains("item-box"))throw new IllegalArgumentException();
                // WeekData must see a wrong-week response before any filtering.
                List<Course> incoming=page.courses;
                a.runOnUiThread(()->{
                    if(ticket!=generation)return;
                    setBusy(false);
                    if(!user.equals(db.account()) || !term.equals(db.xnxq()))return;
                    Runnable update=()->{
                        if(ticket!=generation||a.isDestroyed())return;
                        List<Course> merged;
                        try{merged=WeekData.merge(db.loadCourses(),incoming,week,weeks.size());}
                        catch(WeekData.EmptyWeek e){
                            if(manual)UpdateCheck.failure(a,Feedback.Operation.WEEK,e);
                            else Feedback.record(Feedback.Operation.WEEK,e);
                            notice(manual,e.getMessage()+"，已保留原课表");return;
                        }
                        catch(IllegalArgumentException e){UpdateCheck.failure(a,Feedback.Operation.WEEK,e);notice(manual,"周次不匹配，保留原课表");return;}
                        if(vpn&&!web.owner.isEmpty()&&Schools.prefs(a).getString("webOwner","").isEmpty()){
                            android.content.SharedPreferences p=Schools.prefs(a);
                            ScoreSnapshot grades=ScoreSnapshot.read(Schools.owner(p),p.getString("grades.v1",null));
                            android.content.SharedPreferences.Editor editor=p.edit().putString("webOwner",web.owner);
                            try{
                                if(grades!=null)editor.putString("grades.v1",grades.encode("web:"+Schools.IDS[school]+web.owner));
                                editor.apply();
                            }catch(org.json.JSONException e){UpdateCheck.failure(a,Feedback.Operation.WEEK,e);return;}
                        }
                        db.saveCourses(merged);

                        if(screen!=null && !screen.isFinishing())screen.redrawWeek();
                        try{ReminderScheduler.scheduleAll(a.getApplicationContext());Rain.refresh();}
                        catch(RuntimeException e){notice(manual,"课表已更新，提醒未能重排");return;}
                        notice(manual,"第"+week+"周已刷新");
                    };
                    if(a.isDestroyed()||a.isFinishing())return;
                    if(vpn)Schools.confirmOwner(a,web,!manual,update);else update.run();
                });
            }catch(Exception e){
                a.runOnUiThread(()->{
                    if(ticket!=generation)return;
                    setBusy(false);
                    if(manual)UpdateCheck.failure(a,Feedback.Operation.WEEK,e);
                    else if(vpn||"需要网页验证，请手动刷新".equals(e.getMessage())){
                        Feedback.record(Feedback.Operation.WEEK,e);
                        Toast.makeText(a,"网页刷新失败，已保留课表。请重新登录，或在问题反馈发送匿名日志",Toast.LENGTH_LONG).show();
                    }
                    else if(Feedback.record(Feedback.Operation.WEEK,e)!=null)
                        Toast.makeText(a,"刷新失败，可在设置 → 问题反馈发送匿名日志",Toast.LENGTH_LONG).show();
                    notice(manual,"刷新失败，已保留原课表");
                });
            }
        },"week-refresh").start();
    }
}


