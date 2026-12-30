package com.hltz.classreminder;

import java.io.IOException;
import java.net.URLDecoder;

public final class WebResult {
    public final String main,html;
    public WebResult(String data,String task)throws IOException{
        if(data==null||!data.startsWith("ok:")||data.indexOf('|')<3)
            throw new IOException("已取消网页登录，保留原数据");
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
