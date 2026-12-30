package com.hltz.classreminder;

import java.util.*;
import java.util.regex.*;

public final class ScoreParser {
    private static final Pattern TABLE=Pattern.compile("(?is)<table\\b([^>]*)>(.*?)</table>");
    private static final Pattern ROW=Pattern.compile("(?is)<tr\\b[^>]*>(.*?)</tr>");
    private static final Pattern CELL=Pattern.compile("(?is)<t[hd]\\b[^>]*>(.*?)</t[hd]>");
    private static final Pattern DATA=Pattern.compile("(?i)\\bid\\s*=\\s*['\"]?dataList\\b");

    private static String field(List<String> headers,List<String> row,String... labels){
        for(String label:labels){
            int i=headers.indexOf(label);
            if(i>=0 && i<row.size() && !row.get(i).isEmpty())return row.get(i);
        }
        return "";
    }
    public static List<Score> parse(String html){
        List<Score> scores=new ArrayList<>();
        if(html==null)return scores;
        Matcher tables=TABLE.matcher(html);
        String table=null;
        while(tables.find()){
            String body=tables.group(2);
            if(DATA.matcher(tables.group(1)).find()){table=body;break;}
            if(table==null && body.contains("学分") && (body.contains("成绩")||body.contains("课程")))table=body;
        }
        if(table==null)return scores;
        List<String> headers=Collections.emptyList();
        Matcher rows=ROW.matcher(table);
        while(rows.find()){
            Matcher cells=CELL.matcher(rows.group(1));
            List<String> values=new ArrayList<>(), keys=new ArrayList<>();
            while(cells.find()){
                String value=cells.group(1).replaceAll("<[^>]+>","").replace("&nbsp;"," ")
                    .replace("&#160;"," ").replace("&amp;","&").trim();
                values.add(value);
                keys.add(value.replaceAll("[\\s\\u3000\\u00a0*＊]","").replaceAll("[（(].*?[）)]",""));
            }
            if(keys.contains("学分") || keys.contains("成绩") || keys.contains("课程名称") || keys.contains("课程名")){
                headers=keys;continue;
            }
            if(values.size()<3)continue;
            Score s=new Score();
            if(headers.isEmpty()){
                if(rows.group(1).toLowerCase(Locale.ROOT).contains("<th"))continue;
                s.name=values.get(1);s.nature=values.get(2);
                if(values.size()>3)s.credit=values.get(3);
                if(values.size()>4)s.score=values.get(4);
            }else{
                s.name=field(headers,values,"课程名称","课程名","科目名称","科目","课程","教学科目","课程中文名称");
                s.nature=field(headers,values,"课程性质","性质","课程类型","课程类别","课程属性","课程分类","课程种类");
                s.credit=field(headers,values,"学分","课程学分","获得学分","实得学分");
                s.score=field(headers,values,"成绩","总评成绩","最终成绩","课程成绩","考核成绩","考试成绩","总成绩","综合成绩","百分制成绩","期末成绩");
                s.examType=field(headers,values,"考试类型","考核方式","考试方式","考核类型","考试性质","考核性质");
                s.term=field(headers,values,"开课学期","学期","学年学期","考试学期","修读学期");
                s.gpa=field(headers,values,"绩点","课程绩点","学分绩点","GPA");
            }
            if(!s.name.isEmpty())scores.add(s);
        }
        return scores;
    }
}
