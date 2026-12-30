package com.hltz.classreminder;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.os.Build;
import android.view.*;
import android.view.animation.PathInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.*;
import static android.view.View.*;

public final class Tabs extends FrameLayout {
    private static final String TAG="classflow.tabs";
    private final Shell ui;
    private final Activity host;
    private final ScrollView[] pages=new ScrollView[3];
    private final View[] buttons=new View[3];
    private final TextView[] titles=new TextView[3];
    private final View sync,indicator;
    private final LinearLayout settings;
    private final FrameLayout navigation;
    private int current=-1;
    private String scoreAccount;
    private float position;
    private ValueAnimator motion;

    Tabs(Shell ui,LinearLayout root,ScrollView home,LinearLayout settings){
        super(ui.a);
        this.ui=ui;host=ui.a;this.settings=settings;
        setTag(TAG);
        FrameLayout bar=new FrameLayout(host);
        root.addView(bar,-1,ui.dp(60));
        root.addView(this,new LinearLayout.LayoutParams(-1,0,1));
        navigation=new FrameLayout(host);
        navigation.setBackgroundColor(ui.surface);
        root.addView(navigation,-1,ui.dp(56));
        indicator=new View(host);
        indicator.setBackground(ui.shape(ui.pill,18));
        navigation.addView(indicator,new LayoutParams(ui.dp(64),ui.dp(34),Gravity.CENTER_VERTICAL|Gravity.LEFT));
        navigation.addOnLayoutChangeListener((v,l,t,r,b,ol,ot,or,ob)->placeIndicator());
        LinearLayout strip=new LinearLayout(host);
        navigation.addView(strip,-1,-1);
        String[] names={"课表通","成绩查询","设置"};
        for(int i=0;i<3;i++){
            final int index=i;
            TextView title=titles[i]=new TextView(host);
            Shell.type(title,23,ui.ink);
            title.setText(names[i]);title.setGravity(Gravity.CENTER_VERTICAL);
            title.setPadding(ui.dp(20),0,ui.dp(60),0);
            bar.addView(title,-1,-1);
            View button=buttons[i]=ui.icon(i==2?3:i,i==0?"课表":names[i],v->{
                if(current==index)return;
                v.performHapticFeedback(Build.VERSION.SDK_INT>=27?
                    HapticFeedbackConstants.CLOCK_TICK:HapticFeedbackConstants.VIRTUAL_KEY);
                select(index,true);
            });
            strip.addView(button,new LinearLayout.LayoutParams(0,-1,1));
        }
        sync=ui.icon(4,"刷新课表",v->WeekRefresh.instance.refresh((MainActivity)host,true));
        LayoutParams corner=new LayoutParams(ui.dp(48),ui.dp(48),Gravity.END|Gravity.CENTER_VERTICAL);
        corner.setMarginEnd(ui.dp(8));
        bar.addView(sync,corner);
        WeekRefresh.instance.bind(sync);
        pages[0]=home;
        pages[2]=new ScrollView(host);
        LinearLayout panel=ui.column();
        panel.setPadding(ui.dp(12),0,ui.dp(12),ui.dp(24));
        panel.addView(settings,-1,-2);
        panel.setFocusableInTouchMode(true);
        panel.setDescendantFocusability(FOCUS_BEFORE_DESCENDANTS);
        pages[2].addView(panel,-1,-2);
        addView(home,-1,-1);
        addView(pages[2],-1,-1);
        // The existing login flow shows settings on first use and hides it after full sync.
        root.getViewTreeObserver().addOnGlobalLayoutListener(()->{
            if(current<0){
                boolean grades=host.getIntent().getBooleanExtra("showImportedGrades",false);
                host.getIntent().removeExtra("showImportedGrades");
                select(grades?1:settings.getVisibility()==VISIBLE?2:0,false);
            }
            else if(settings.getVisibility()==GONE){
                settings.setVisibility(VISIBLE);
                if(current==2)select(0,true);
            }
        });
    }
    private void placeIndicator(){
        indicator.setTranslationX((position+0.5f)*navigation.getWidth()/3f-ui.dp(64)/2f);
    }
    private void select(int next,boolean animate){
        if(motion!=null)motion.cancel();
        int old=current;
        current=next;
        if(next==1){
            String account=new Store(host).account();
            if(pages[1]!=null && !account.equals(scoreAccount)){
                removeView(pages[1]);
                pages[1]=null;
            }
            scoreAccount=account;
        }
        if(pages[next]==null){
            pages[next]=ui.scorePage();
            pages[next].setVisibility(INVISIBLE);
            addView(pages[next],-1,-1);
        }
        if(old==2){
            ((InputMethodManager)host.getSystemService(Activity.INPUT_METHOD_SERVICE))
                .hideSoftInputFromWindow(getWindowToken(),0);
            settings.clearFocus();
        }
        settings.setVisibility(VISIBLE);
        float[] alpha=new float[3], offset=new float[3];
        float origin=position;
        for(int i=0;i<3;i++){
            buttons[i].setSelected(i==next);
            buttons[i].invalidate();
            if(pages[i]==null){titles[i].setVisibility(INVISIBLE);continue;}
            ScrollView page=pages[i];
            boolean shown=old>=0 && page.getVisibility()==VISIBLE;
            alpha[i]=shown?page.getAlpha():0;
            offset[i]=shown?page.getTranslationX():Integer.compare(i,old)*ui.dp(16);
            if(i==next){page.setVisibility(VISIBLE);titles[i].setVisibility(VISIBLE);}
            page.setImportantForAccessibility(i==next?IMPORTANT_FOR_ACCESSIBILITY_AUTO:IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
        pages[next].bringToFront();
        sync.setEnabled(next==0 && !WeekRefresh.instance.busy);
        sync.setAlpha(next==0?1f:0f);
        sync.setVisibility(next==0?VISIBLE:INVISIBLE);
        if(!animate){frame(1,origin,alpha,offset);return;}
        frame(0,origin,alpha,offset);
        motion=ValueAnimator.ofFloat(0,1);
        motion.setDuration(250);
        motion.setInterpolator(new PathInterpolator(0.2f,0,0,1));
        motion.addUpdateListener(anim->frame((Float)anim.getAnimatedValue(),origin,alpha,offset));
        motion.start();
    }
    private void frame(float t,float origin,float[] alpha,float[] offset){
        position=origin+(current-origin)*t;
        placeIndicator();
        for(int i=0;i<3;i++){
            if(pages[i]==null)continue;
            float end=i==current?1:0;
            float opacity=alpha[i]+(end-alpha[i])*t;
            float x=offset[i]*(1-t)+Integer.compare(i,current)*ui.dp(16)*t;
            pages[i].setAlpha(opacity);pages[i].setTranslationX(x);
            titles[i].setAlpha(opacity);titles[i].setTranslationX(x*.5f);
            if(i!=current && t>=1){
                pages[i].setVisibility(INVISIBLE);titles[i].setVisibility(INVISIBLE);
            }
        }
    }
    @Override protected void onDetachedFromWindow(){
        if(motion!=null)motion.cancel();
        super.onDetachedFromWindow();
    }
    public static boolean back(Activity host){
        Tabs tabs=host.getWindow().getDecorView().findViewWithTag(TAG);
        if(tabs==null || tabs.current<=0)return false;
        tabs.select(0,true);
        return true;
    }
}

