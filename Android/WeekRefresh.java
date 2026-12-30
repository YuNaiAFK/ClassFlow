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
        if(a==screen)UpdateCheck.resume(a,pending);
        if(pending && a==screen){
            pending=false;
            if(autoEnabled(screen))refresh(screen,false);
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
        if(Schools.web(a)){if(manual)Schools.openWeb(a);return;}
        if(busy || !a.btnSync.isEnabled()){notice(manual,"正在同步课表");return;}
        Store db=new Store(a.getApplicationContext());
        List<WeekInfo> weeks=db.loadWeeks();
        String user=db.account(), password=db.password(), term=db.xnxq(), sjms=db.sjms();
        if(user.isEmpty() || password.isEmpty() || term.isEmpty() || sjms.isEmpty() || weeks.isEmpty()){
            notice(manual,"请先在设置中保存并同步课表");return;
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
                SchoolClient client=new SchoolClient(school);
                client.login(user,password);
                String html=client.fetchKbHtml(sjms,term,date);
                ScheduleParser.KbResult page=ScheduleParser.parseKbHtml(html);
                if(page.rows.isEmpty() && page.courses.isEmpty() ||
                   page.courses.isEmpty() && html.contains("item-box"))throw new IllegalArgumentException();
                a.runOnUiThread(()->{
                    if(ticket!=generation)return;
                    setBusy(false);
                    if(!user.equals(db.account()) || !term.equals(db.xnxq()))return;
                    List<Course> merged;
                    try{merged=WeekData.merge(db.loadCourses(),page.courses,week,weeks.size());}
                    catch(IllegalArgumentException e){UpdateCheck.failure(a,Feedback.Operation.WEEK,e);notice(manual,"周次不匹配，保留原课表");return;}
                    db.saveCourses(merged);
                    if(screen!=null && !screen.isFinishing())screen.redrawWeek();
                    try{ReminderScheduler.scheduleAll(a.getApplicationContext());}
                    catch(RuntimeException e){notice(manual,"课表已更新，提醒未能重排");return;}
                    notice(manual,"第"+week+"周已刷新");
                });
            }catch(Exception e){
                a.runOnUiThread(()->{
                    if(ticket!=generation)return;
                    setBusy(false);
                    if(manual)UpdateCheck.failure(a,Feedback.Operation.WEEK,e);
                    else if(Feedback.record(Feedback.Operation.WEEK,e)!=null)
                        Toast.makeText(a,"刷新失败，可在设置 → 问题反馈发送匿名日志",Toast.LENGTH_LONG).show();
                    notice(manual,"刷新失败，已保留原课表");
                });
            }
        },"week-refresh").start();
    }
}


