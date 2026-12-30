package com.hltz.classreminder;

import java.util.*;
import org.json.*;

final class ScoreSnapshot {
    final long time;
    final List<Score> rows;
    ScoreSnapshot(long time,List<Score> rows){this.time=time;this.rows=rows;}

    static boolean usable(List<Score> rows){
        if(rows==null)return false;
        for(Score s:rows){
            String grade=s.score.trim();
            if(!s.name.trim().isEmpty() && !grade.isEmpty() && !grade.matches("[-—]+"))return true;
        }
        return false;
    }
    String encode(String owner)throws JSONException{
        if(owner.isEmpty() || !usable(rows))throw new IllegalArgumentException();
        JSONArray data=new JSONArray();
        for(Score s:rows){
            data.put(new JSONArray().put(s.name).put(s.nature).put(s.credit).put(s.score)
                    .put(s.examType).put(s.term).put(s.gpa));
        }
        return new JSONObject().put("owner",owner).put("time",time).put("rows",data).toString();
    }
    static ScoreSnapshot read(String owner,String raw){
        if(owner.isEmpty() || raw==null)return null;
        try{
            JSONObject record=new JSONObject(raw);
            if(!owner.equals(record.getString("owner")))return null;
            JSONArray data=record.getJSONArray("rows");
            List<Score> rows=new ArrayList<>();
            for(int i=0;i<data.length();i++){
                JSONArray row=data.getJSONArray(i);
                Score s=new Score();
                s.name=row.getString(0);s.nature=row.getString(1);s.credit=row.getString(2);
                s.score=row.getString(3);s.examType=row.getString(4);s.term=row.getString(5);s.gpa=row.getString(6);
                rows.add(s);
            }
            return usable(rows)?new ScoreSnapshot(record.getLong("time"),rows):null;
        }catch(JSONException invalid){return null;}
    }
}
