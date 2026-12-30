package com.hltz.classreminder;
import java.util.*;
import java.text.SimpleDateFormat;
class WeekTest {
 static Course item(String room,String weeks){ Course c=new Course();c.name="数学";c.room=room;c.weeks=weeks;return c; }
 public static void main(String[] args)throws Exception{
    Course original=item("A","第1-6周"),incoming=item("B","第1-6周");
    WeekData.merge(Arrays.asList(original),Arrays.asList(incoming),2,6);
    assert original.weeks.equals("第1-6周")&&incoming.weeks.equals(original.weeks);
    List<Course> data=WeekData.merge(Arrays.asList(item("A","第1-6周"),item("B","第2周")),Arrays.asList(item("C","第1-6周")),3,6);
    assert data.size()==3;
    for(int w=1;w<=6;w++){
        String result="";
        for(Course c:data)if(ScheduleParser.weekIncluded(c.weeks,w))result+=c.room;
        assert result.equals(w==3?"C":w==2?"AB":"A"):result;
    }
    data=WeekData.merge(data,Arrays.asList(item("C","")),3,6);
    assert data.size()==3;
    assert WeekData.merge(data,Collections.emptyList(),3,6).size()==2;
    WeekInfo w=new WeekInfo();w.index=1;w.date="2026-12-28";
    SimpleDateFormat f=new SimpleDateFormat("yyyy-MM-dd");
    assert WeekData.target(Arrays.asList(w),-1,f.parse("2027-01-03"))==1;
    assert WeekData.target(Arrays.asList(w),-1,f.parse("2027-01-04"))==0;
    assert WeekData.target(Arrays.asList(w),1,f.parse("2027-01-04"))==1;
    System.out.println("Week tests passed");
 }
}
