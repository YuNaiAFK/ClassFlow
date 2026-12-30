package com.hltz.classreminder;

import java.util.*;
import java.util.regex.*;

public final class ClassRules {
    private static final Pattern RANGE=Pattern.compile("(\\d{1,2})(?:-(\\d{1,2}))?");
    private static final Pattern LABEL=Pattern.compile("第?\\s*\\d{1,2}(?:\\s*[-~～至—–,，、]\\s*\\d{1,2})*\\s*(?:[（(][单双]周?[）)])?周(?:\\s*[（(]?[单双]周?[）)]?)?");
    public static String label(String html){
        Matcher m=LABEL.matcher(html.replaceAll("<[^>]+>"," "));
        StringJoiner out=new StringJoiner(",");
        while(m.find())out.add(m.group().trim());
        return out.toString();
    }
    public static boolean included(String text,int week){
        if(text==null||text.trim().isEmpty()||week==0)return true;
        String s=text.replaceFirst("^\\s*(?:上课周次|教学周次|周次|教学周)\\s*[:：]?\\s*","").replaceAll("[\\s第次()（）]","").replaceAll("[，、;；]",",").replaceAll("[~～至—–]","-");
        if(s.equals("单周")||s.equals("双周"))return (week%2==1)==s.startsWith("单");
        // Each group may have its own parity, e.g. 1-8周(单),10-16周(双).
        boolean parsed=false;
        for(String group:s.split("(?<=[单双周]),")){
            boolean allowed=group.contains("单")?week%2==1:!group.contains("双")||week%2==0;
            for(String part:group.replaceAll("[单双周]","").split(",")){
                Matcher m=RANGE.matcher(part);
                if(!m.matches())continue;
                int lo=Integer.parseInt(m.group(1)),hi=m.group(2)==null?lo:Integer.parseInt(m.group(2));
                if(lo<1||hi<lo||hi>53)continue;
                parsed=true;
                if(allowed&&week>=lo&&week<=hi)return true;
            }
        }
        return !parsed;
    }

    public static final int MAX=30;
    private static final String[] DEFAULT={"08:30","10:20","14:00","15:50","19:00","20:30"};
    private static final Pattern CLOCK=Pattern.compile("([01]?\\d|2[0-3]):([0-5]\\d)");
    public static int minutes(String range){
        if(range==null)return -1;
        Matcher m=CLOCK.matcher(range.split("-",2)[0].trim());
        return m.matches()?Integer.parseInt(m.group(1))*60+Integer.parseInt(m.group(2)):-1;
    }
    public static String format(int minutes){
        return String.format(Locale.ROOT,"%02d:%02d",minutes/60,minutes%60);
    }
    public static String resolve(int n,String custom,String school){
        if(minutes(custom)>=0)return custom;
        if(minutes(school)>=0)return school;
        return n>0&&n<=12?DEFAULT[(n-1)/2]:"";
    }
    // Even sections without their own time inherit the preceding section.
    public static int conflict(String[] custom,String[] school){
        int last=0,finish=-1,latestCustom=0;
        for(int n=1;n<custom.length;n++){
            boolean changed=minutes(custom[n])>=0;
            if(n%2==0&&!changed&&minutes(school[n])<0)continue;
            String range=resolve(n,custom[n],school[n]);
            int start=minutes(range);
            if(start<0)continue;
            if(start<finish&&(changed||latestCustom==last&&last!=0))return changed?n:last;
            if(changed)latestCustom=n;
            last=n;
            String[] parts=range.split("-");
            finish=parts.length==2?Math.max(start+1,minutes(parts[1])):start+1;
        }
        return 0;
    }
    public static final String CONFLICT="时间与其他节次重叠或顺序颠倒，请调整起止时间";
    public static String normalize(String input){
        String s=input.trim().replace('：',':').replaceAll("[~～至—–]","-").replaceAll("\\s+","");
        if(s.isEmpty())return "";
        String[] t=s.split("-",-1);
        int a=minutes(t[0]);
        if(t.length>2||a<0||t.length==2&&minutes(t[1])<=a)throw new IllegalArgumentException("请填写 08:30 或 08:30-10:00，结束时间须晚于开始时间");
        return format(a)+(t.length==2?"-"+format(minutes(t[1])):"");
    }
}
