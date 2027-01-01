package com.hltz.classreminder;

import java.io.IOException;
import java.net.URLDecoder;

public final class WebResult {
    public final String main,html;
    public final String owner;
    private final Feedback.PageFailure problem;
    public IOException failure(){
        return problem!=null?problem:new IOException("未读取到完整课表和成绩");
    }
    public boolean sameOwner(String previous){return !owner.isEmpty() && owner.equals(previous);}
    public boolean incomplete(){return main.isEmpty()||grades.isEmpty();}
    public static final String CONFIRM="网页未显示可核对的学号。请确认本次登录与本地课表属于同一账号。切换账号请先退出登录。";
    public final java.util.List<Score> grades=new java.util.ArrayList<>();
    public String summary(){
        return main.isEmpty()?"成绩已更新，课表未更新":grades.isEmpty()?"课表已更新，成绩未更新":"课表和成绩已更新";
    }
    public WebResult(String data,String task)throws IOException{
        if(data==null||!data.startsWith("ok:")||data.indexOf('|')<3)
            throw new IOException("已取消网页登录，保留原数据");
        // A fixed tag travels alongside successful data; never copy arbitrary
        // text from the web page into a diagnostic or log.
        if(data.startsWith("ok:!")){
            if(data.length()<9||!data.substring(3,9).matches("![SG](00[467]|01[024]|[45][0-9]{2})!"))
                throw new IOException("网页数据不完整");
            problem=new Feedback.PageFailure(data.charAt(4)=='S'?Feedback.PageFailure.SCHEDULE:Feedback.PageFailure.GRADES,
                    Integer.parseInt(data.substring(5,8)));
            data="ok:"+data.substring(9);
            if(!task.equals("both"))throw problem;
        }else problem=null;
        int marker=data.lastIndexOf('#');
        boolean weekly=task.equals("weekly");
        owner=(weekly||task.equals("both"))&&marker>0&&data.substring(marker+1).matches("[A-Za-z0-9_-]{5,32}")?data.substring(marker+1):"";
        if(!owner.isEmpty())data=data.substring(0,marker);
        if(weekly||task.equals("both")){
            int split=data.lastIndexOf('|');
            if(split==data.indexOf('|'))throw new IOException("网页数据不完整");
            WebResult schedule=null;
            if(split>4)try{schedule=new WebResult(data.substring(0,split),weekly?"week":"all");}
            catch(IOException | RuntimeException invalid){}
            main=schedule==null?"":schedule.main;
            html=schedule==null?"":schedule.html;
            if(weekly){
                if(schedule==null)throw new IOException("未识别到有效课表");
                return;
            }
            try{
                for(Score s:ScoreParser.parse(URLDecoder.decode(data.substring(split+1),"UTF-8")))
                    if(!s.name.trim().isEmpty()&&!s.score.trim().isEmpty()&&!s.score.trim().matches("[-—]+"))grades.add(s);
            }catch(RuntimeException invalid){grades.clear();}
            if(main.isEmpty()&&grades.isEmpty()){
                if(problem!=null)throw problem;
                throw new IOException("未识别到有效课表或成绩");
            }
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
