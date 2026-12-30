package com.hltz.classreminder;

import java.io.*;
import java.nio.file.*;
import java.time.*;
import java.util.*;
import java.util.function.*;

final class Planner {
    final Path file;
    final Properties p=new Properties();
    List<Course> local=new ArrayList<>(), remote=new ArrayList<>();
    List<Score> scores=new ArrayList<>();
    LocalDate start=LocalDate.now().with(DayOfWeek.MONDAY);
    Planner(Path path)throws IOException{
        file=path;
        if(!Files.exists(file))return;
        try(InputStream in=Files.newInputStream(file)){p.load(in);}
        start=LocalDate.parse(p.getProperty("start"));
        for(String key:List.of("local","remote")){
            for(int i=0;i<count(key);i++){
                String k=key+i+".";
                Course c=new Course();c.name=get(k+"name");c.room=get(k+"room");c.teacher=get(k+"teacher");
                c.dayOfWeek=count(k+"day");c.startSection=count(k+"a");c.endSection=count(k+"b");c.weeks=get(k+"weeks");
                (key.equals("local")?local:remote).add(c);
            }
        }
        for(int i=0;i<count("grades");i++){
            String k="g"+i+".";
            Score s=new Score();s.name=get(k+"name");s.credit=get(k+"credit");s.gpa=get(k+"gpa");
            s.term=get(k+"term");s.score=get(k+"score");s.nature=get(k+"nature");s.examType=get(k+"type");scores.add(s);
        }
    }
    private Planner(Planner source){file=source.file;restore(source);}
    Planner snapshot(){return new Planner(this);}
    void restore(Planner source){
        p.clear();p.putAll(source.p);start=source.start;
        local=new ArrayList<>(source.local);remote=new ArrayList<>(source.remote);scores=new ArrayList<>(source.scores);
    }
    int count(String k){return Integer.parseInt(p.getProperty(k,"0"));}
    String get(String k){return p.getProperty(k,"");}
    void put(String k,Object v){p.setProperty(k,String.valueOf(v));}
    void saveOrRestore(Planner before)throws IOException{
        try{save();}catch(IOException e){restore(before);throw new IOException("本地保存失败");}
    }
    void save()throws IOException{
        p.keySet().removeIf(key->key.toString().matches("(local|remote|g)[0-9]+\\..+"));
        put("start",start);
        for(String key:List.of("local","remote")){
            List<Course> items=key.equals("local")?local:remote;
            put(key,items.size());
            int i=0;
            for(Course c:items){
                String k=key+(i++)+".";
                put(k+"name",c.name);put(k+"room",c.room);put(k+"teacher",c.teacher);put(k+"weeks",c.weeks);
                put(k+"day",c.dayOfWeek);put(k+"a",c.startSection);put(k+"b",c.endSection);
            }
        }
        put("grades",scores.size());
        int i=0;
        for(Score s:scores){
            String k="g"+(i++)+".";
            put(k+"name",s.name);put(k+"credit",s.credit);put(k+"gpa",s.gpa);
            put(k+"term",s.term);put(k+"score",s.score);put(k+"nature",s.nature);put(k+"type",s.examType);
        }
        Files.createDirectories(file.getParent());
        Path tmp=Files.createTempFile(file.getParent(),"data",".tmp");
        try{
            try(OutputStream out=Files.newOutputStream(tmp)){p.store(out,"ClassFlow");}
            Files.move(tmp,file,StandardCopyOption.ATOMIC_MOVE,StandardCopyOption.REPLACE_EXISTING);
        }finally{Files.deleteIfExists(tmp);}
    }
    void clear(){
        remote.clear();scores.clear();p.keySet().removeIf(k->k.toString().matches("(date|slot)[0-9]+"));
        for(String k:List.of("term","synced","owner","webOwner","school","scoreDate","password","weeks","remark"))p.remove(k);
    }
    boolean on(String key){return Boolean.parseBoolean(p.getProperty(key,"true"));}
    int days(){return count("days")==0?127:count("days");}
    int preferred(){
        int n=current();
        return on("weekend") && LocalDate.now().getDayOfWeek().getValue()>=6 && n<(count("weeks")==0?53:count("weeks")) && !start.isAfter(LocalDate.now())?n+1:n;
    }
    int current(){return Math.max(1,Math.min(53,(int)java.time.temporal.ChronoUnit.WEEKS.between(start,LocalDate.now())+1));}
    List<Course> at(int week,int day,int first){
        List<Course> result=new ArrayList<>();
        for(List<Course> list:List.of(remote,local))for(Course c:list)
            if(c.dayOfWeek==day && c.startSection<=first+1 && c.endSection>=first && (week==0||ScheduleParser.weekIncluded(c.weeks,week)))result.add(c);
        return result;
    }
    static String weeks(String raw){
        String s=raw.replace("第","").replace("周","").replace("，",",").replace(" ","");
        if(!s.matches("[0-9]{1,2}(-[0-9]{1,2})?(,[0-9]{1,2}(-[0-9]{1,2})?)*"))throw new IllegalArgumentException();
        for(String span:s.split(",")){
            String[] parts=span.split("-");
            int a=Integer.parseInt(parts[0]),b=Integer.parseInt(parts[parts.length-1]);
            if(a<1 || b<a || b>53)throw new IllegalArgumentException();
        }
        return "第"+s+"周";
    }
}
