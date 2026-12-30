package com.hltz.classreminder;

import android.app.AlertDialog;
import android.content.*;
import android.widget.*;
import java.util.*;
import java.net.*;
import java.io.*;
import org.json.*;

public final class Rain {
    private static Context app;
    static void init(Context context){app=context.getApplicationContext();}
    static WeatherPlace place(){
        return WeatherPlace.resolve(Schools.school(app),Schools.prefs(app).getString("rainPlace",""));
    }
    static void install(Shell ui,LinearLayout panel){
        for(int i=0;i<panel.getChildCount();i++){
            if(!(panel.getChildAt(i) instanceof CheckBox))continue;
            CheckBox box=(CheckBox)panel.getChildAt(i);
            if(!box.getText().toString().startsWith("下雨提醒"))continue;
            box.setText("降雨提醒 · 提前 60 分钟");
            SharedPreferences prefs=Schools.prefs(app);
            String[] options=WeatherPlace.options(Schools.school(app));
            int selected=prefs.getString("rainPlace","").isEmpty()?0:place().ordinal()+1;
            Button button=new Button(ui.a);ui.style(button);
            button.setText("天气位置 · "+options[selected]);
            button.setOnClickListener(v->new AlertDialog.Builder(ui.a).setTitle("天气位置")
                .setSingleChoiceItems(options,selected,(dialog,n)->{
                    dialog.dismiss();
                    if(n==selected)return;
                    prefs.edit().putString("rainPlace",WeatherPlace.choice(n)).apply();
                    ui.a.getIntent().putExtra("reopenAppearance",true);
                    ui.a.recreate();
                }).setNegativeButton("取消",null).show());
            panel.addView(button,i+1,new LinearLayout.LayoutParams(-1,-2));return;
        }
    }
    static void refresh(){new Thread(Rain::schedule,"rain-reschedule").start();}
    public static void schedule(){
        SharedPreferences prefs=Schools.prefs(app);
        if(!prefs.getBoolean("weather_enabled",true))return;
        WeatherPlace requested=place();
        int school=Schools.school(app),epoch=prefs.getInt("alarmEpoch",0);
        try{
            Map<String,Integer> weather=new WeatherClient().fetchHourlyProb();
            if(requested==place()&&school==Schools.school(app)&&epoch==prefs.getInt("alarmEpoch",0))
                WeatherScheduler.scheduleAll(app,weather);
        }catch(Exception unavailable){android.util.Log.w("ClassFlow","降雨预报暂不可用");}
    }
    public static String hourly(){
        return place().open()+"&hourly=precipitation_probability,weathercode&timezone=Asia%2FShanghai&forecast_days=8";
    }
    public static String qweather(String prefix){return prefix+place().qweather()+"&key=";}
    public static Map<String,String> daily()throws Exception{
        URL url=new URL(place().open()+"&daily=precipitation_probability_max&timezone=Asia%2FShanghai&forecast_days=8");
        HttpURLConnection c=(HttpURLConnection)url.openConnection();
        c.setConnectTimeout(8000);c.setReadTimeout(8000);
        try(Scanner s=new Scanner(c.getInputStream(),"UTF-8")){
            JSONObject day=new JSONObject(s.useDelimiter("\\A").next()).getJSONObject("daily");
            JSONArray dates=day.getJSONArray("time"),prob=day.getJSONArray("precipitation_probability_max");
            Map<String,String> map=new HashMap<>();
            for(int i=0;i<dates.length();i++)if(!prob.isNull(i))map.put(dates.getString(i),prob.getInt(i)>=50?"雨":"");
            return map;
        }finally{c.disconnect();}
    }
    public static void mark(Context c,Intent i){
        AccountPanel.mark(c,i);
        i.putExtra("rainPlace",place().name()).putExtra("rainSchool",Schools.school(c));
    }
    public static boolean accept(Context c,Intent i){
        SharedPreferences p=Schools.prefs(c);
        return i.getIntExtra("scheduleFormat",0)==2&&p.getBoolean("weather_enabled",true)&&place().name().equals(i.getStringExtra("rainPlace"))
            &&i.getIntExtra("rainSchool",-1)==Schools.school(c)
            &&i.getIntExtra("alarmEpoch",-1)==p.getInt("alarmEpoch",0)
            &&(Schools.web(c)||AccountPanel.signedIn(p));
    }
}
