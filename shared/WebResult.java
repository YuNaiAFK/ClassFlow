package com.hltz.classreminder;

import java.io.IOException;
import java.net.URLDecoder;

public final class WebResult {
    public final String main,html;
    public final java.util.List<Score> grades=new java.util.ArrayList<>();
    public String summary(){
        return main.isEmpty()?"成绩已更新，课表未更新":grades.isEmpty()?"课表已更新，成绩未更新":"课表和成绩已更新";
    }
    public WebResult(String data,String task)throws IOException{
        if(data==null||!data.startsWith("ok:")||data.indexOf('|')<3)
            throw new IOException("已取消网页登录，保留原数据");
        if(task.equals("both")){
            int split=data.lastIndexOf('|');
            if(split==data.indexOf('|'))throw new IOException("网页数据不完整");
            WebResult schedule=null;
            if(split>4)try{schedule=new WebResult(data.substring(0,split),"all");}
            catch(IOException | RuntimeException invalid){}
            main=schedule==null?"":schedule.main;
            html=schedule==null?"":schedule.html;
            try{
                for(Score s:ScoreParser.parse(URLDecoder.decode(data.substring(split+1),"UTF-8")))
                    if(!s.name.trim().isEmpty()&&!s.score.trim().isEmpty()&&!s.score.trim().matches("[-—]+"))grades.add(s);
            }catch(RuntimeException invalid){grades.clear();}
            if(main.isEmpty()&&grades.isEmpty())throw new IOException("未识别到有效课表或成绩");
            return;
        }
        int i=data.indexOf('|');
        main=URLDecoder.decode(data.substring(3,i),"UTF-8");
        html=URLDecoder.decode(data.substring(i+1),"UTF-8");
        if(task.equals("grades")){
            for(Score s:ScoreParser.parse(html))if(!s.name.trim().isEmpty()&&!s.score.trim().isEmpty())return;
            throw new IOException("未识别到有效成绩");
        }
        ScheduleParser.KbResult kb=ScheduleParser.parseKbHtml(html);
        if(ScheduleParser.extractWeeks(main).isEmpty() || ScheduleParser.extractSjms(main).isEmpty()
                || ScheduleParser.extractXnxq(main).isEmpty() || kb.rows.isEmpty()
                || (kb.courses.isEmpty() && (task.equals("all") || html.contains("item-box"))))
            throw new IOException("未识别到有效课表");
    }
}
