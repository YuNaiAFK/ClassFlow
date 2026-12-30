package com.hltz.classreminder;
import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.*;
import android.graphics.drawable.*;
import android.view.*;
import android.widget.*;
import static android.view.View.*;
import static android.widget.LinearLayout.LayoutParams;

public final class Shell {
    public static final class Palette extends android.app.Application {
        private static android.content.res.Resources resources;
        @Override public void onCreate(){
            super.onCreate();
            resources=getResources();
            registerActivityLifecycleCallbacks(WeekRefresh.instance);
        }
        static boolean night;
        public static int color(String token){
            if("scoreAccent".equals(token))token=night?"#D0BCFF":"#6750A4";
            if(night){
                switch(token){
                    case "#FFF8FF": token="#141218";break;
                    case "#FFFFFF": case "#F3EDF7": token="#211F26";break;
                    case "#111827": case "#1F2937": token="#E6E0E9";break;
                    case "#9CA3AF": case "#625B71": case "#49454F": token="#D1D5DB";break;
                    case "#16A34A": token="#81D79D";break;
                    case "#DC2626": token="#FFB4AB";break;
                }
            }
            if(android.os.Build.VERSION.SDK_INT<31 || resources==null)return Color.parseColor(token);
            int id;
            switch(token){
                case "#6750A4": id=android.R.color.system_accent1_600;break;
                case "#4F378B": id=android.R.color.system_accent1_700;break;
                case "#D0BCFF": id=android.R.color.system_accent1_200;break;
                case "#E0E7FF": case "#EADDFF": id=android.R.color.system_accent1_100;break;
                case "#E8DEF8": id=android.R.color.system_accent2_100;break;
                case "#4A4458": id=android.R.color.system_accent2_700;break;
                case "#FFF8FF": id=android.R.color.system_neutral1_10;break;
                case "#F3EDF7": id=android.R.color.system_neutral2_50;break;
                case "#141218": id=android.R.color.system_neutral1_900;break;
                case "#211F26": case "#2B2930": id=android.R.color.system_neutral2_800;break;
                case "#1D1B20": id=android.R.color.system_neutral1_900;break;
                case "#E6E0E9": id=android.R.color.system_neutral1_100;break;
                case "#49454F": id=android.R.color.system_neutral2_700;break;
                case "#625B71": id=android.R.color.system_neutral2_600;break;
                default:return Color.parseColor(token);
            }
            return resources.getColor(id,null);
        }
    }
    static android.content.SharedPreferences appearance(Activity a){
        return a.getSharedPreferences("appearance",0);
    }
    public static boolean isDark(Activity a){
        int mode=appearance(a).getInt("mode",0);
        return mode==2 || (mode==0 && (a.getResources().getConfiguration().uiMode &
            android.content.res.Configuration.UI_MODE_NIGHT_MASK)==android.content.res.Configuration.UI_MODE_NIGHT_YES);
    }
    public static void applyTheme(Activity a){
        Palette.night=isDark(a);
        if(Palette.night)a.setTheme(a.getResources().getIdentifier("KbtDark","style",a.getPackageName()));
    }
    void installAppearance(LinearLayout panel){
        panel.removeViewAt(0);
        int field=0;
        for(int i=0;i<panel.getChildCount();i++){
            View v=panel.getChildAt(i);
            if(v instanceof EditText)v.setId(0x00701000+field++);
        }
        TextView label=new TextView(a);
        label.setText("外观模式");label.setTextSize(14);label.setTextColor(ink);
        label.setPadding(dp(4),dp(8),0,dp(10));
        panel.addView(label,0);
        LinearLayout row=new LinearLayout(a);
        row.setBackground(shape(surface,24));row.setPadding(dp(3),dp(3),dp(3),dp(3));
        panel.addView(row,1,new LayoutParams(-1,-2));
        int current=appearance(a).getInt("mode",0);
        String[] names={"跟随系统","浅色","深色"};
        for(int i=0;i<names.length;i++){
            final int choice=i;
            TextView tab=new TextView(a);
            tab.setText(names[i]);tab.setGravity(Gravity.CENTER);tab.setTextSize(14);
            tab.setSelected(i==current);tab.setTextColor(i==current?primary:ink);
            tab.setBackground(new RippleDrawable(ColorStateList.valueOf((primary&0xffffff)|0x24000000),
                shape(i==current?pill:Color.TRANSPARENT,22),shape(-1,22)));
            tab.setOnClickListener(v->{
                if(current==choice)return;
                appearance(a).edit().putInt("mode",choice).apply();
                a.getIntent().putExtra("reopenAppearance",true);
                a.recreate();
            });
            row.addView(tab,new LayoutParams(0,dp(44),1));
        }
        if(a.getIntent().getBooleanExtra("reopenAppearance",false)){
            a.getIntent().removeExtra("reopenAppearance");
            panel.setVisibility(VISIBLE);
        }
    }

    final Activity a; final boolean dark;
    final int bg, surface, ink, primary, pill;
    int dp(int n){return Math.round(n*a.getResources().getDisplayMetrics().density);}
    Shell(Activity a, boolean dark){
        this.a=a; this.dark=dark;
        bg=dark?Palette.color("#141218"):Palette.color("#FFF8FF");
        surface=dark?Palette.color("#211F26"):Palette.color("#F3EDF7");
        ink=dark?Palette.color("#E6E0E9"):Palette.color("#1D1B20");
        primary=dark?Palette.color("#D0BCFF"):Palette.color("#6750A4");
        pill=dark?Palette.color("#4A4458"):Palette.color("#E8DEF8");
        Window w=a.getWindow();
        w.setStatusBarColor(bg);
        w.setNavigationBarColor(surface);
        w.getDecorView().setSystemUiVisibility(dark?0:SYSTEM_UI_FLAG_LIGHT_STATUS_BAR |
            (android.os.Build.VERSION.SDK_INT>=26?SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR:0));
    }
    GradientDrawable shape(int color,int radius){
        GradientDrawable g=new GradientDrawable();g.setColor(color);g.setCornerRadius(dp(radius));return g;
    }
    LinearLayout column(){
        LinearLayout v=new LinearLayout(a); v.setOrientation(LinearLayout.VERTICAL); return v;
    }
    View icon(int id,String name,View.OnClickListener action){
        View v=new View(a){
            protected void onDraw(Canvas c){
                float d=getResources().getDisplayMetrics().density;
                c.translate(getWidth()/2f,getHeight()/2f);c.scale(d,d);
                Paint p=new Paint(1);
                if(isSelected()){p.setColor(pill);c.drawRoundRect(-30,-16,30,16,16,16,p);}
                p.setColor(isSelected()?primary:ink);p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(1.85f);p.setStrokeCap(Paint.Cap.ROUND);p.setStrokeJoin(Paint.Join.ROUND);
                switch(id){
                case 0:c.drawRoundRect(-9,-8,9,10,2,2,p);c.drawLines(new float[]{-5,-10,-5,-6,5,-10,5,-6,-9,-3,9,-3,-4,2,-2,2,2,2,4,2,-4,6,-2,6},p);break;
                case 1:c.drawLines(new float[]{-8,9,9,9,-6,5,-6,-2,0,5,0,-9,6,5,6,-5},p);break;
                case 3:for(int i=-6;i<=6;i+=6){int x=i==0?-4:4;c.drawLine(-9,i,x-2,i,p);c.drawCircle(x,i,2,p);c.drawLine(x+2,i,9,i,p);}break;
                default:c.drawArc(-8,-8,8,8,25,295,false,p);c.drawLines(new float[]{7,-10,7,-5,7,-5,2,-5},p);
                }
            }
        };
        v.setContentDescription(name);if(android.os.Build.VERSION.SDK_INT>=26)v.setTooltipText(name);
        v.setBackground(new RippleDrawable(ColorStateList.valueOf((primary & 0x00ffffff) | 0x24000000),null,shape(-1,28)));
        v.setOnClickListener(action);return v;
    }
    void style(View v){
        if(v instanceof CheckBox){
            CheckBox b=(CheckBox)v;b.setButtonTintList(ColorStateList.valueOf(primary));
            b.setTextSize(13);b.setMinHeight(dp(40));b.setText(b.getText().toString().replace("（可选）",""));
        }else if(v instanceof Button){
            v.setBackground(shape(primary,28));((Button)v).setTextColor(dark?Palette.color("#141218"):Color.WHITE);v.setMinimumHeight(dp(48));
        }else if(v instanceof EditText){
            v.setBackground(shape(surface,12));v.setPadding(dp(14),dp(12),dp(14),dp(12));
        }else if(v instanceof TextView){((TextView)v).setTextSize(13);}
        if(v instanceof ViewGroup && !(v instanceof Spinner)){
            ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)style(g.getChildAt(i));
        }
    }
    public static View wrap(Activity a, ScrollView scroll, boolean dark){return new Shell(a,dark).layout(scroll);}
    static final int MIN_SP=10, DEFAULT_SP=14, MAX_SP=22;
    int fontSp;
    int scaled(int base){return Math.max(9,Math.round(base*fontSp/14f));}

    public static boolean restoreWeekdays(Activity a,boolean[] days){
        boolean weekdays=appearance(a).getBoolean("weekdaysOnly",false);
        if(weekdays)days[5]=days[6]=false;
        return weekdays;
    }
    public static void saveWeekdays(Activity a,boolean enabled){
        appearance(a).edit().putBoolean("weekdaysOnly",enabled).apply();
    }
    View daySelector(LinearLayout groups){
        LinearLayout strip=new LinearLayout(a);
        int[][] states={{-android.R.attr.state_enabled},{android.R.attr.state_checked},{}};
        int[] colors={dark?0xff96919e:0xff817b88,primary,ink};
        for(int i=0;i<groups.getChildCount();i++){
            LinearLayout group=(LinearLayout)groups.getChildAt(i);
            while(group.getChildCount()>0){
                CheckBox day=(CheckBox)group.getChildAt(0);
                group.removeViewAt(0);
                day.setButtonDrawable((Drawable)null);
                day.setMinWidth(0);day.setMinimumWidth(0);
                day.setPadding(0,0,0,0);day.setGravity(Gravity.CENTER);
                day.setTextSize(13);day.setTextColor(new ColorStateList(states,colors));
                StateListDrawable fill=new StateListDrawable();
                fill.addState(states[0],shape(Color.TRANSPARENT,16));
                fill.addState(states[1],shape(pill,16));
                fill.addState(states[2],shape(surface,16));
                InsetDrawable inset=new InsetDrawable(fill,dp(2),dp(6),dp(2),dp(6));
                day.setBackground(new RippleDrawable(ColorStateList.valueOf((primary&0xffffff)|0x22000000),inset,null));
                day.setPadding(0,0,0,0);
                strip.addView(day,new LayoutParams(0,dp(48),1));
            }
        }
        return strip;
    }
    void styleSwitch(Switch toggle){
        toggle.setTextColor(ink);
        toggle.setTextSize(15);
        toggle.setSwitchPadding(dp(12));
        toggle.setMinimumHeight(dp(56));
        toggle.setPadding(dp(4),0,dp(4),0);
    }
    void installAutoRefresh(LinearLayout panel){
        Switch toggle=new Switch(a);
        toggle.setText("打开应用时自动刷新课表");
        styleSwitch(toggle);
        toggle.setChecked(WeekRefresh.autoEnabled(a));
        toggle.setOnCheckedChangeListener((button,checked)->
            appearance(a).edit().putBoolean(WeekRefresh.AUTO,checked).apply());
        panel.addView(toggle,3,new LayoutParams(-1,-2));
    }
    void installFontSize(LinearLayout panel,ViewGroup grid){
        LinearLayout controls=column(), line=new LinearLayout(a);
        line.setGravity(Gravity.CENTER_VERTICAL);
        TextView label=new TextView(a), reset=new TextView(a), sample=new TextView(a);
        type(label,14,ink);type(reset,14,primary);
        reset.setText("恢复默认");reset.setGravity(Gravity.CENTER);
        reset.setPadding(dp(10),0,dp(10),0);
        line.addView(label,new LayoutParams(0,-2,1));line.addView(reset,-2,dp(48));
        controls.addView(line,-1,-2);
        SeekBar slider=new SeekBar(a);
        slider.setContentDescription("课表字体大小");
        slider.setMax(MAX_SP-MIN_SP);slider.setProgress(fontSp-MIN_SP);
        slider.setThumbTintList(ColorStateList.valueOf(primary));
        slider.setProgressTintList(ColorStateList.valueOf(primary));
        controls.addView(slider,-1,dp(44));
        sample.setBackground(shape(surface,14));
        sample.setPadding(dp(14),dp(12),dp(14),dp(12));
        controls.addView(sample,-1,-2);
        controls.setPadding(dp(4),dp(8),dp(4),dp(10));
        panel.addView(controls,2,new LayoutParams(-1,-2));
        Runnable preview=()->{
            label.setText("课表字体大小   "+fontSp+" sp");
            reset.setEnabled(fontSp!=DEFAULT_SP);reset.setAlpha(reset.isEnabled()?1f:0.6f);
            sample.setTextColor(ink);
            android.text.SpannableString text=new android.text.SpannableString("高等数学    08:30 · 2教-401");
            text.setSpan(new android.text.style.RelativeSizeSpan((float)scaled(11)/fontSp),4,text.length(),33);
            sample.setTextSize(fontSp);sample.setText(text);
        };
        preview.run();
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(){
            public void onStartTrackingTouch(SeekBar bar){}
            public void onStopTrackingTouch(SeekBar bar){}
            public void onProgressChanged(SeekBar bar,int progress,boolean user){
                fontSp=MIN_SP+progress;
                appearance(a).edit().putInt("gridFontSp",fontSp).apply();
                preview.run();
                for(int i=0;i<grid.getChildCount();i++)sizeRow(grid.getChildAt(i));
                grid.requestLayout();
            }
        });
        reset.setOnClickListener(v->slider.setProgress(DEFAULT_SP-MIN_SP));
    }
    void watchGrid(ViewGroup grid){
        fontSp=appearance(a).getInt("gridFontSp",DEFAULT_SP);
        grid.setPadding(dp(2),dp(2),dp(2),dp(2));
        grid.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener(){
            public void onChildViewRemoved(View parent,View child){}
            public void onChildViewAdded(View parent,View child){sizeRow(child);}
        });
    }
    void sizeRow(View child){
        int day=scaled(13),section=scaled(12),detail=scaled(11);
        if(child instanceof TextView){type((TextView)child,fontSp,ink);return;}
        if(!(child instanceof LinearLayout))return;
        LinearLayout row=(LinearLayout)child;
        boolean header=row.getChildAt(0) instanceof TextView;
        row.getLayoutParams().height=LayoutParams.WRAP_CONTENT;
        row.setMinimumHeight(dp(Math.round((header?48:92)*fontSp/14f)));
        int muted=dark?0xffd0cdd6:0xff49454f;
        for(int i=0;i<row.getChildCount();i++){
            View cell=row.getChildAt(i);
            if(cell instanceof TextView){type((TextView)cell,day,ink);continue;}
            if(!(cell instanceof LinearLayout))continue;
            LinearLayout box=(LinearLayout)cell;
            box.setPadding(dp(2),dp(5),dp(2),dp(5));
            for(int j=0;j<box.getChildCount();j++){
                TextView text=(TextView)box.getChildAt(j);
                if(header)type(text,j==0?day:detail,j==0?ink:muted);
                else if(i==0){
                    type(text,j==0?section:detail,j==0?ink:muted);
                    if(j==1)text.setText(text.getText().toString().replaceFirst("\\s*[-–~至]\\s*","\n"));
                }else{
                    type(text,j==0?fontSp:detail,j==0?ink:muted);
                    text.setMaxLines(j==0?Math.max(3,(fontSp+3)/5):2);
                    if(j==0)text.setTypeface(Typeface.create("sans-serif-medium",Typeface.NORMAL));
                }
            }
        }
    }
    static void type(TextView text,int size,int color){
        text.setTextSize(size);text.setTextColor(color);text.setIncludeFontPadding(false);
    }
    public static void queryPage(Activity a,View content){
        Shell ui=new Shell(a,isDark(a));
        ViewGroup body=(ViewGroup)((ScrollView)content).getChildAt(0);
        content.setBackgroundColor(ui.bg);
        ViewGroup header=(ViewGroup)body.getChildAt(0);
        header.setBackgroundColor(ui.bg);header.setElevation(0);
        ViewGroup line=(ViewGroup)header.getChildAt(0);
        type((TextView)line.getChildAt(0),15,ui.primary);
        type((TextView)line.getChildAt(1),20,ui.ink);
        type((TextView)line.getChildAt(2),12,ui.primary);
        ui.style(body.getChildAt(1));
        Button export=(Button)body.getChildAt(5);
        export.setBackground(ui.shape(ui.pill,24));export.setTextColor(ui.primary);
        type((TextView)body.getChildAt(6),13,ui.ink);

        type((TextView)body.getChildAt(2),14,ui.ink);
        type((TextView)body.getChildAt(3),14,ui.primary);
        ScoreActivity page=(ScoreActivity)a;
        page.termFilter=new ScoreFilter(page,ui,body);
    }
    View layout(ScrollView scroll){
        LinearLayout root=column(), body=(LinearLayout)scroll.getChildAt(0);
        root.setBackgroundColor(bg);scroll.setBackgroundColor(bg);
        LinearLayout header=(LinearLayout)body.getChildAt(0);
        LinearLayout old=(LinearLayout)header.getChildAt(0);
        View scores=old.getChildAt(1);
        View weather=body.getChildAt(1), terms=body.getChildAt(2), tip=body.getChildAt(3);
        View grid=body.getChildAt(7), notes=body.getChildAt(9);
        LinearLayout settings=(LinearLayout)body.getChildAt(8);
        Switch weekend=(Switch)body.getChildAt(4);
        View days=daySelector((LinearLayout)body.getChildAt(5));
        LinearLayout options=(LinearLayout)body.getChildAt(6);
        Switch weekdays=(Switch)options.getChildAt(0);
        options.removeView(weekdays);
        body.removeAllViews();
        LinearLayout bar=new LinearLayout(a), nav=new LinearLayout(a);
        bar.setGravity(Gravity.CENTER_VERTICAL);bar.setPadding(dp(20),0,dp(8),0);
        TextView title=new TextView(a);title.setTextSize(23);title.setTextColor(ink);
        bar.addView(title,new LayoutParams(0,-2,1));
        View sync=icon(4,"刷新课表",v->WeekRefresh.instance.refresh((MainActivity)a,true));
        bar.addView(sync,dp(48),dp(48));
        WeekRefresh.instance.bind(sync);
        root.addView(bar,-1,dp(60));root.addView(scroll,new LayoutParams(-1,0,1));
        nav.setBackgroundColor(surface);root.addView(nav,-1,dp(52));
        LinearLayout schedule=column();
        body.setPadding(dp(12),dp(6),dp(12),dp(24));
        body.addView(schedule,-1,-2);body.addView(settings,-1,-2);body.addView(notes,-1,-2);
        schedule.addView(weather);terms.setBackground(shape(pill,24));
        terms.setPadding(dp(14),dp(4),dp(6),dp(4));terms.setMinimumHeight(dp(48));
        schedule.addView(terms);schedule.addView(tip);
        schedule.addView(days,-1,-2);
        watchGrid((ViewGroup)grid);schedule.addView(grid);style(settings);installAppearance(settings);installFontSize(settings,(ViewGroup)grid);
        installAutoRefresh(settings);
        UpdateCheck.install(this,settings);
        styleSwitch(weekend);
        weekend.setText("周末自动切换到下一周课表");
        settings.addView(weekend,3,new LayoutParams(-1,-2));
        styleSwitch(weekdays);
        weekdays.setText("仅显示周一至周五");
        settings.addView(weekdays,4,new LayoutParams(-1,-2));
        settings.setBackground(shape(bg,0));settings.setPadding(dp(6),0,dp(6),dp(16));
        type((TextView)notes,13,dark?0xffc9c5d0:0xff565360);notes.setPadding(0,dp(12),0,0);type((TextView)tip,14,primary);
        ((TextView)notes).setText("点按课程可查看详情。为保证提醒准时送达，请允许自启动并将电池策略设为「不限制」。");
        View home=icon(0,"课表",v->{settings.setVisibility(GONE);scroll.smoothScrollTo(0,0);});
        View prefs=icon(3,"设置",v->settings.setVisibility(VISIBLE));
        for(View item:new View[]{home,icon(1,"成绩",v->scores.performClick()),prefs})
            nav.addView(item,new LayoutParams(0,-1,1));
        Runnable update=()->{
            boolean edit=settings.getVisibility()==VISIBLE;
            home.setSelected(!edit);prefs.setSelected(edit);title.setText(edit?"课表通 · 设置":"课表通");
            schedule.setVisibility(edit?GONE:VISIBLE);sync.setVisibility(edit?GONE:VISIBLE);scroll.scrollTo(0,0);
        };
        update.run();
        root.getViewTreeObserver().addOnGlobalLayoutListener(()->{
            if(prefs.isSelected()!=(settings.getVisibility()==VISIBLE))update.run();
        });
        return root;
    }
}


