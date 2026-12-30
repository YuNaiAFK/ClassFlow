package com.hltz.classreminder;

import android.app.*;
import android.content.*;
import android.view.*;
import android.widget.*;

public final class ClassTimes {
    private static String key(Context c,int n){return "bell."+Schools.school(c)+"."+n;}
    private static String school(Context c,int n){
        for(ScheduleParser.KbRow row:new Store(c).loadKbRows())
            if(row.startSection==n&&ClassRules.minutes(row.timeText)>=0)return row.timeText;
        return "";
    }
    private static String range(Context c,int n){
        String custom=Schools.prefs(c).getString(key(c,n),"");
        String raw=school(c,n);
        if(n%2==0&&raw.isEmpty()&&custom.isEmpty())return range(c,n-1);
        return ClassRules.resolve(n,custom,raw);
    }
    public static int minutes(Context c,int n){return ClassRules.minutes(range(c,n));}
    public static String display(Context c,ScheduleParser.KbRow row){
        return ClassRules.resolve(row.startSection,Schools.prefs(c).getString(key(c,row.startSection),""),row.timeText);
    }
    static void install(Shell ui,LinearLayout settings){
        Button button=new Button(ui.a);button.setText("设置作息时间");ui.style(button);
        button.setOnClickListener(v->edit(ui));
        settings.addView(button,Math.min(5,settings.getChildCount()),new LinearLayout.LayoutParams(-1,-2));
    }
    private static void edit(Shell ui){
        Activity a=ui.a;
        SharedPreferences prefs=Schools.prefs(a);
        LinearLayout body=ui.column();int pad=ui.dp(18);body.setPadding(pad,0,pad,pad);
        TextView hint=new TextView(a);
        hint.setText("按课程的起始节次填写，如 08:30-10:00 或 08:30。留空使用学校时间或默认时间。第 13 节起没有时间则不提醒。");
        body.addView(hint);
        EditText[] inputs=new EditText[ClassRules.MAX+1];
        for(int i=1;i<inputs.length;i++){
            LinearLayout row=new LinearLayout(a);row.setGravity(Gravity.CENTER_VERTICAL);
            TextView label=new TextView(a);label.setText("第 "+i+" 节");row.addView(label,ui.dp(72),-2);
            EditText input=inputs[i]=new EditText(a);input.setSingleLine();input.setTextSize(15);
            input.setContentDescription(label.getText());
            input.setText(prefs.getString(key(a,i),""));
            String raw=school(a,i);
            if(raw.isEmpty()&&i%2==0)input.setHint("同上一节");
            else input.setHint(raw.isEmpty()?(i>12?"未设置":"默认 "+ClassRules.resolve(i,"","")):"学校 "+raw);
            row.addView(input,new LinearLayout.LayoutParams(0,ui.dp(48),1));body.addView(row);
        }
        ScrollView scroll=new ScrollView(a);scroll.addView(body);
        AlertDialog dialog=new AlertDialog.Builder(a).setTitle("作息时间").setView(scroll)
            .setPositiveButton("保存",null).setNegativeButton("取消",null).setNeutralButton("恢复默认",null).create();
        dialog.show();
        dialog.getButton(-3).setOnClickListener(v->{for(int i=1;i<inputs.length;i++)inputs[i].setText("");});
        dialog.getButton(-1).setOnClickListener(v->{
            SharedPreferences.Editor editor=prefs.edit();
            for(int i=1;i<inputs.length;i++)try{
                String value=ClassRules.normalize(inputs[i].getText().toString());
                if(value.isEmpty())editor.remove(key(a,i));else editor.putString(key(a,i),value);
            }catch(IllegalArgumentException e){inputs[i].requestFocus();inputs[i].setError(e.getMessage());return;}
            if(!PrivateStore.available())return;
            editor.putInt("alarmEpoch",prefs.getInt("alarmEpoch",0)+1).apply();
            dialog.dismiss();
            ((MainActivity)a).redrawWeek();
            try{ReminderScheduler.scheduleAll(a);Rain.schedule();}
            catch(RuntimeException e){Toast.makeText(a,"时间已保存，请检查提醒权限",Toast.LENGTH_LONG).show();}
        });
    }
}
