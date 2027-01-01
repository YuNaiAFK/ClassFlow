package com.hltz.classreminder;
import java.util.*;
import java.text.SimpleDateFormat;

final class WeekData {
    static int target(List<WeekInfo> weeks,int selected,Date today){
        if(selected>0)return selected<=weeks.size()?selected:0;
        SimpleDateFormat fmt=new SimpleDateFormat("yyyy-MM-dd",Locale.CHINA);
        int index=ScheduleParser.currentWeekIndex(weeks,fmt.format(today));
        Calendar last=Calendar.getInstance();
        last.setTime(today);last.add(Calendar.DAY_OF_MONTH,-6);
        return index>0 && index<=weeks.size() && weeks.get(index-1).date.compareTo(fmt.format(last.getTime()))>=0?index:0;
    }
    static List<Object> key(Course c){
        return Arrays.<Object>asList(c.dayOfWeek,c.startSection,c.endSection,c.name,c.room,c.teacher);
    }
    static Course copy(Course c){
        Course out=new Course();out.name=c.name;out.teacher=c.teacher;out.room=c.room;
        out.startSection=c.startSection;out.endSection=c.endSection;out.dayOfWeek=c.dayOfWeek;out.weeks=c.weeks;
        return out;
    }
    static final class EmptyWeek extends IllegalArgumentException {
        EmptyWeek(){super("校方返回空课表，请核对后同步整学期");}
    }
    static List<Course> merge(List<Course> old,List<Course> fresh,int week,int count){
        if(week<1 || week>count)throw new IllegalArgumentException();
        // A timetable skeleton can be returned during maintenance. Only a
        // full semester sync may remove the last local lesson of a week.
        if(fresh.isEmpty())for(Course c:old)
            if(ScheduleParser.weekIncluded(c.weeks,week))throw new EmptyWeek();
        Map<List<Object>,Course> incoming=new LinkedHashMap<>();
        for(Course c:fresh){
            if(ScheduleParser.weekIncluded(c.weeks,week))incoming.put(key(c),copy(c));
        }
        if(!fresh.isEmpty() && incoming.isEmpty())throw new IllegalArgumentException();
        List<Course> result=new ArrayList<>();
        for(Course c:old){
            if(!ScheduleParser.weekIncluded(c.weeks,week) || incoming.remove(key(c))!=null){
                result.add(c);continue;
            }
            StringJoiner remaining=new StringJoiner(",");
            for(int n=1;n<=count;n++){
                if(n!=week && ScheduleParser.weekIncluded(c.weeks,n))remaining.add(String.valueOf(n));
            }
            if(remaining.length()>0){c=copy(c);c.weeks="第"+remaining+"周";result.add(c);}
        }
        for(Course c:incoming.values()){c.weeks="第"+week+"周";result.add(c);}
        return result;
    }
}
