package com.hltz.classreminder;

import java.util.*;
import java.util.regex.*;
import org.json.*;

final class PortalTables {
    private static String cell(JSONArray row,int col){
        JSONArray blocks=row.optJSONArray(col);
        return blocks==null || blocks.optJSONArray(0)==null?"":blocks.optJSONArray(0).optString(0).trim();
    }
    static List<Score> grades(JSONArray tables)throws JSONException{
        List<Score> result=new ArrayList<>();
        for(int i=0;i<tables.length();i++){
            JSONArray table=tables.getJSONArray(i);
            StringBuilder html=new StringBuilder("<table id=\"dataList\">");
            boolean header=false;
            for(int r=0;r<table.length();r++){
                JSONArray row=table.getJSONArray(r);
                StringBuilder line=new StringBuilder();
                for(int col=0;col<row.length();col++){
                    String value=cell(row,col).replace("&","&amp;").replace("<","＜").replace(">","＞");
                    line.append("<td>").append(value).append("</td>");
                }
                String key=line.toString().replaceAll("\\s","");
                if(key.contains("成绩") && (key.contains("课程")||key.contains("科目")))header=true;
                if(header)html.append("<tr>").append(line).append("</tr>");
            }
            if(header)result.addAll(ScoreParser.parse(html.append("</table>").toString()));
        }
        return result;
    }
    static final Pattern DAY=Pattern.compile("(?:星期|周|礼拜)([一二三四五六日天])");
    static final Pattern SECTION=Pattern.compile("(\\d{1,2})\\s*(?:[-~至、,，－—]\\s*(\\d{1,2}))?\\s*(?:小)?节");
    static final Pattern WEEKS=Pattern.compile("(?<![0-9:])(\\d{1,2}(?:[-,]\\d{1,2})*)周(?:[（(]?([单双]))?");
    static String weeks(String value){
        String text=value.replace("（周）","周").replace("(周)","周").replaceAll("[ \\t]","").replaceAll("[，、]",",").replaceAll("[~至－—]","-");
        Matcher m=WEEKS.matcher(text);
        TreeSet<Integer> ids=new TreeSet<>();
        while(m.find()){
            for(String range:m.group(1).split(",")){
                String[] pair=range.split("-");
                int from=Integer.parseInt(pair[0]),to=Integer.parseInt(pair[pair.length-1]);
                if(from<1 || to>53 || from>to)continue;
                for(int n=from;n<=to;n++)
                    if(m.group(2)==null || n%2==("单".equals(m.group(2))?1:0))ids.add(n);
            }
        }
        if(ids.isEmpty())return "";
        StringJoiner out=new StringJoiner(",","第","周");
        for(int n:ids)out.add(""+n);
        return out.toString();
    }
    static List<Course> courses(JSONArray tables)throws JSONException{
        List<Course> result=new ArrayList<>();
        for(int t=0;t<tables.length();t++){
            JSONArray table=tables.getJSONArray(t);
            Map<Integer,Integer> days=new LinkedHashMap<>();
            for(int r=0;r<table.length();r++){
                JSONArray row=table.getJSONArray(r);
                if(days.isEmpty()){
                    for(int col=0;col<row.length();col++){
                        Matcher day=DAY.matcher(cell(row,col).replaceAll("\\s",""));
                        if(day.find())days.put(col,Math.min(7,1+"一二三四五六日天".indexOf(day.group(1))));
                    }
                    if(days.size()<5)days.clear();
                    continue;
                }
                String section="";
                for(int k=0;k<days.keySet().iterator().next();k++)section+=" "+cell(row,k);
                for(Map.Entry<Integer,Integer> day:days.entrySet()){
                    JSONArray parts=row.optJSONArray(day.getKey());
                    if(parts==null)continue;
                    for(int j=0;j<parts.length();j++){
                        JSONArray b=parts.getJSONArray(j);
                        String raw=b.getString(0);
                        Matcher sec=SECTION.matcher(raw);
                        if(!sec.find()){
                            sec=SECTION.matcher(section.replaceAll("(?<!\\d)(\\d\\d)(\\d\\d)节","$1-$2节"));
                            if(!sec.find())continue;
                        }
                        Course c=new Course();
                        c.startSection=Integer.parseInt(sec.group(1));
                        c.endSection=sec.group(2)==null?c.startSection:Integer.parseInt(sec.group(2));
                        if(c.startSection<1 || c.endSection<c.startSection || c.endSection>30)continue;
                        c.dayOfWeek=day.getValue();
                        c.name=raw.split("\\n")[0].replaceFirst("^课程名称[：:]","").trim();
                        c.teacher=b.optString(1);c.room=b.optString(2);
                        c.weeks=weeks(b.optString(3).isEmpty()?raw:b.optString(3));
                        for(String line:raw.split("\\n")){
                            if(line.matches("^(?:任课)?教师[：:].*"))c.teacher=line.replaceFirst("^.*?[：:]","").trim();
                            if(line.matches("^(?:上课)?(?:教室|地点)[：:].*"))c.room=line.replaceFirst("^.*?[：:]","").trim();
                        }
                        if(!c.name.isEmpty() && !c.weeks.isEmpty())result.add(c);
                    }
                }
            }
        }
        return result;
    }
}
