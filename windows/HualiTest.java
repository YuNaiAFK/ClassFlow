package com.hltz.classreminder;

import java.io.*;
import java.net.*;
import java.util.*;
import static java.nio.charset.StandardCharsets.UTF_8;

// Standalone JVM: all HTTPS requests are served in memory.
class HualiTest {
    static int requests;
    static boolean challenge,postChallenge;
    static class Fixture extends HttpURLConnection {
        Fixture(URL u){super(u);}
        public void connect(){}
        public void disconnect(){}
        public boolean usingProxy(){return false;}
        public OutputStream getOutputStream(){return OutputStream.nullOutputStream();}
        public int getResponseCode(){return 200;}
        public InputStream getInputStream(){
            requests++;
            assert url.getHost().equals("www.hltz.net") && url.getPath().startsWith("/hlzy_jsxsd/");
            if(challenge)return new ByteArrayInputStream("请输入验证码".getBytes(UTF_8));
            String reply=switch(method+" "+url.getPath().substring("/hlzy_jsxsd".length())){
                case "GET /framework/xsMainV.htmlx" -> "<script>var RANDOMCODE='请输入验证码'</script><form action='/hlzy_jsxsd/xk/LoginToXk'><input name='userAccount'><input name='userPassword'><input name='encoded'></form>";
                case "POST /xk/LoginToXk" -> postChallenge?"验证码错误":"<script>var RANDOMCODE=true;</script>欢迎登录";
                case "GET /framework/xsMainV_new.htmlx" -> "<option value=\"2026-09-07\">第1周</option>2026-2027-1 data-value=\"0123456789abcdef0123456789abcdef\"";
                case "GET /framework/mainV_index_loadkb.htmlx" -> "<tr><td>1~2节</td><td><div class='item-box'><p>数学</p>第1-16周</div></td></tr>";
                case "GET /kscj/cjcx_frm" -> "ok";
                case "POST /kscj/cjcx_list" -> "<table id='dataList'><tr><th>课程名称</th><th>学分</th><th>成绩</th></tr><tr><td>数学</td><td>3</td><td>90</td></tr></table>";
                default -> throw new AssertionError(url);
            };
            return new ByteArrayInputStream(reply.getBytes(UTF_8));
        }
    }
    public static void main(String[] args)throws Exception{
        URL.setURLStreamHandlerFactory(protocol->"https".equals(protocol)?new URLStreamHandler(){
            protected URLConnection openConnection(URL url){return new Fixture(url);}
        }:null);
        CampusClient client=new CampusClient(0,Base64.getEncoder()::encodeToString);
        client.login("sample","sample");
        String main=client.fetchMainNew();
        String kb=client.fetchKbHtml(ScheduleParser.extractSjms(main),ScheduleParser.extractXnxq(main),"all");
        Course course=ScheduleParser.parseKbHtml(kb).courses.getFirst();
        assert course.name.equals("数学") && course.weeks.equals("第1-16周");
        assert ScoreParser.parse(client.fetchScores("")).getFirst().score.equals("90");
        assert requests==6;
        challenge=true;
        try{client.login("sample","sample");throw new AssertionError();}
        catch(CampusClient.VerificationRequired expected){assert requests==7;}
        challenge=false;postChallenge=true;
        try{client.login("sample","sample");throw new AssertionError();}
        catch(CampusClient.VerificationRequired expected){assert requests==9;}
        String data="ok:"+URLEncoder.encode(main,UTF_8)+"|"+URLEncoder.encode(kb,UTF_8);
        assert new WebResult(data,"all").html.equals(kb);
        String grades=URLEncoder.encode("<table id='dataList'><tr><th>课程名称</th><th>学分</th><th>成绩</th></tr><tr><td>数学</td><td>3</td><td>90</td></tr></table>",UTF_8);
        if(args.length>0){
            WebResult tables=new WebResult(java.nio.file.Files.readString(java.nio.file.Path.of(args[0])).trim(),"both");
            Course lesson=ScheduleParser.parseKbHtml(tables.html).courses.getFirst();
            assert lesson.dayOfWeek==3&&lesson.startSection==3&&lesson.endSection==4;
            assert lesson.name.equals("线性代数")&&lesson.teacher.equals("示例教师")&&lesson.room.equals("A201");
            assert ScheduleParser.weekIncluded(lesson.weeks,3)&&!ScheduleParser.weekIncluded(lesson.weeks,4);
            assert tables.grades.getFirst().score.equals("88")&&tables.grades.getFirst().gpa.equals("3.5");
            assert ScheduleParser.extractWeeks(tables.main).getFirst().date.equals("2026-09-07");
        }
        WebResult marked=new WebResult(data+"|"+grades+"#TEST0001","both");
        assert marked.sameOwner("TEST0001")&&!marked.sameOwner("TEST0002")&&!marked.incomplete();
        WebResult weekly=new WebResult(data+"|#TEST0001","weekly");
        assert weekly.sameOwner(marked.owner)&&weekly.grades.isEmpty()&&!weekly.main.isEmpty();
        WebResult both=new WebResult(data+"|"+grades,"both");
        assert both.html.equals(kb)&&both.grades.getFirst().score.equals("90");
        assert new WebResult(data+"|","both").grades.isEmpty();
        assert new WebResult("ok:||"+grades,"both").main.isEmpty();
        try{new WebResult("ok:||","both");throw new AssertionError();}
        catch(IOException expected){}
        try{new WebResult(null,"grades");throw new AssertionError();}
        catch(IOException expected){}
        System.out.println("Huali login, timetable and grade fixtures passed");
    }
}
