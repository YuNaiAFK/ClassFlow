package com.hltz.classreminder;
import java.util.*;
import java.text.SimpleDateFormat;
class WeekTest {
 static Course item(String room,String weeks){ Course c=new Course();c.name="数学";c.room=room;c.weeks=weeks;return c; }
 public static void main(String[] args)throws Exception{
    assert !ScheduleParser.weekIncluded("第1-16周（单）",2);
    assert !ScheduleParser.weekIncluded("1-8周",12);
    assert ScheduleParser.weekIncluded("第1-8周(单)，第10–16周（双）",12);
    assert !ScheduleParser.weekIncluded("第1-8周(单)，第10–16周（双）",11);
    assert !ScheduleParser.weekIncluded("2,4,6,8周",3);
    assert !ScheduleParser.weekIncluded(ClassRules.label("<b>第1-16周(双)</b>"),1);
    assert ClassRules.normalize("8：00~09:10").equals("08:00-09:10");
    assert ClassRules.resolve(13,"","").isEmpty();
    assert ClassRules.resolve(13,"","21:35").equals("21:35");
    assert ClassRules.resolve(13,"20:30","21:35").equals("20:30");
    try{ClassRules.normalize("19:00-18:00");throw new AssertionError();}catch(IllegalArgumentException ok){}
    javax.crypto.SecretKey key=javax.crypto.KeyGenerator.getInstance("AES").generateKey();
    byte[] sealed=LocalCipher.seal(key,"courses","测试课表");
    assert LocalCipher.open(key,"courses",sealed).equals("测试课表");
    try{LocalCipher.open(key,"grades.v1",sealed);throw new AssertionError();}
    catch(java.security.GeneralSecurityException ok){}
    String[] bells=new String[31],school=new String[31];
    bells[1]="08:10-09:10";bells[2]="09:00";
    assert ClassRules.conflict(bells,school)==2;
    bells[2]="09:10";assert ClassRules.conflict(bells,school)==0;
    bells[3]="08:00";assert ClassRules.conflict(bells,school)==3;
    assert !ClassRules.included("周次：1-8周",10);
    String opts="<option selected value='2026-09-07'>第一周</option><option value='2026-09-14'>第2周</option>";
    assert ScheduleParser.extractWeeks(opts).size()==2&&ScheduleParser.extractFirstWeekDate(opts).equals("2026-09-07");
    String one="<div class='item-box'><p>数学</p>第1-16周(单)</div>";
    String two="<div class=\"item-box other\"><p>音乐</p><span data-src=\"item3.png\">周次：1-8周</span></div>";
    String html="<tr><td>1-2节</td><td>"+one+"</td><td>"+two+"</td></tr>";
    ScheduleParser.KbResult parsed=ScheduleParser.parseKbHtml(html);
    assert parsed.courses.size()==2&&parsed.courses.get(1).dayOfWeek==2;
    assert parsed.courses.get(0).startSection==1&&parsed.courses.get(0).endSection==2;
    assert !ClassRules.included(parsed.courses.get(1).weeks,10);
    assert ScheduleParser.parseKbHtml(html.replace("1-2节","13节")).courses.get(0).startSection==13;
    try{ScheduleParser.parseKbHtml(html.replace("<p>音乐</p>",""));throw new AssertionError();}catch(IllegalArgumentException ok){}
    try{ScheduleParser.parseKbHtml(html.replace("1-2节","未知"));throw new AssertionError();}catch(IllegalArgumentException ok){}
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
    try{
        WeekData.merge(data,Arrays.asList(item("wrong","第4周")),3,6);
        throw new AssertionError("wrong week accepted");
    }catch(IllegalArgumentException expected){}
    assert data.stream().anyMatch(c->ScheduleParser.weekIncluded(c.weeks,3));
    try{WeekData.merge(data,Collections.emptyList(),3,6);throw new AssertionError("erased a populated week");}
    catch(WeekData.EmptyWeek expected){}
    assert data.size()==3;
    assert WeekData.merge(Arrays.asList(item("A","第1周")),Collections.emptyList(),3,6).size()==1;
    WeekInfo w=new WeekInfo();w.index=1;w.date="2026-12-28";
    SimpleDateFormat f=new SimpleDateFormat("yyyy-MM-dd");
    assert WeekData.target(Arrays.asList(w),-1,f.parse("2027-01-03"))==1;
    assert WeekData.target(Arrays.asList(w),-1,f.parse("2027-01-04"))==0;
    assert WeekData.target(Arrays.asList(w),1,f.parse("2027-01-04"))==1;
    System.out.println("Week tests passed");
 }
}
