package com.hltz.classreminder;

import java.util.*;
import java.util.regex.*;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;

public class ScheduleParser {

    public static class KbResult {
        public List<Course> courses = new ArrayList<>();
        public List<KbRow> rows = new ArrayList<>();
        public String remark = "";
    }

    public static class KbRow {
        public int endSection;
        public int startSection;
        public String timeText = "";
        public String label = "";
    }

    private static final Pattern SECTIONS=Pattern.compile(
        "(?<!\\d)(\\d{1,2})\\s*(?:[-~～至—–,，]\\s*(\\d{1,2})\\s*)?(?:小)?节");
    private static final Pattern TIME=Pattern.compile("([0-9]{1,2}:\\d\\d)(?:\\s*[-~～至—–]\\s*([0-9]{1,2}:\\d\\d))?");
    private static final Pattern DAY=Pattern.compile("(?:星期|周)([一二三四五六日天])");
    private static final Pattern TEACHER=Pattern.compile("(?:任课)?教师\\s*[:：]\\s*([^\\s]+)");
    private static final Pattern ITEM=Pattern.compile("(?i)\\bclass\\s*=\\s*['\"][^'\"]*\\bitem-box\\b[^'\"]*['\"]");
    private static IllegalArgumentException incomplete(){
        return new IllegalArgumentException("课表格式不完整，已停止同步，请检查节次和课程信息");
    }
    private static int[] sections(String text){
        Matcher m=SECTIONS.matcher(text);
        if(!m.find())return null;
        int a=Integer.parseInt(m.group(1)), b=m.group(2)==null?a:Integer.parseInt(m.group(2));
        if(a<1||b<a||b>ClassRules.MAX)throw incomplete();
        return new int[]{a,b};
    }
    private static String iconText(Element box,String icon){
        for(Element tag:box.select("span")){
            for(org.jsoup.nodes.Attribute attr:tag.attributes())
                if(attr.getValue().contains(icon))return tag.text();
            Element image=tag.selectFirst("img");
            if(image!=null&&image.attr("src").contains(icon))return tag.text();
        }
        return "";
    }
    private static void row(KbResult result,int[] sec,String title){
        if(sec==null)return;
        Matcher m=TIME.matcher(title.replace('：',':'));
        String time=m.find()?m.group(1)+(m.group(2)==null?"":"-"+m.group(2)):"";
        for(KbRow r:result.rows)if(r.startSection==sec[0]&&r.endSection==sec[1]){
            if(r.timeText.isEmpty())r.timeText=time;
            return;
        }
        KbRow r=new KbRow();r.startSection=sec[0];r.endSection=sec[1];r.timeText=time;
        r.label=(sec[0]==sec[1]?String.valueOf(sec[0]):sec[0]+"-"+sec[1])+"节";
        result.rows.add(r);
    }
    public static KbResult parseKbHtml(String html){
        KbResult result=new KbResult();
        if(html==null||html.trim().isEmpty())return result;
        // Responses can be a document, a complete table, or just a list of rows.
        Element doc=Jsoup.parse("<table>"+html+"</table>");
        // Account for every marked course, including malformed blocks outside a data cell.
        Set<List<Object>> unique=new HashSet<>();
        int consumed=0;
        for(Element tr:doc.select("tr")){
            Elements cells=tr.children();
            if(cells.size()<2)continue;
            String title=cells.first().text();
            if(title.startsWith("备注")){result.remark=cells.get(1).text();continue;}
            int[] slot=sections(title);
            row(result,slot,title);
            int day=1;
            for(int i=1;i<cells.size();i++){
                Element cell=cells.get(i);
                for(Element box:cell.select(".item-box")){
                    if(box.closest("tr")!=tr)continue;
                    Element name=box.selectFirst("p");
                    if(name==null||name.text().isEmpty()||TEACHER.matcher(name.text()).lookingAt())throw incomplete();
                    Course c=new Course();c.name=name.text();
                    String text=box.text();
                    int[] sec=sections(text);
                    if(sec==null)sec=slot;
                    if(sec==null)throw incomplete();
                    if(slot==null)row(result,sec,title);
                    c.startSection=sec[0];c.endSection=sec[1];
                    Matcher weekday=DAY.matcher(text);
                    c.dayOfWeek=weekday.find()?Math.min(7," 一二三四五六日天".indexOf(weekday.group(1))):day;
                    if(c.dayOfWeek<1||c.dayOfWeek>7)throw incomplete();
                    Matcher teacher=TEACHER.matcher(text);
                    if(teacher.find())c.teacher=teacher.group(1);
                    else{
                        Element outside=cell.clone();outside.select(".item-box").remove();
                        Matcher common=TEACHER.matcher(outside.text());
                        if(common.find())c.teacher=common.group(1);
                    }
                    c.room=iconText(box,"item1.png");
                    c.weeks=iconText(box,"item3.png");
                    if(c.weeks.isEmpty())c.weeks=ClassRules.label(text);
                    if(unique.add(Arrays.<Object>asList(c.name,c.teacher,c.room,c.weeks,c.dayOfWeek,c.startSection,c.endSection)))
                        result.courses.add(c);
                    consumed++;
                }
                String span=cell.attr("colspan");
                day+=span.matches("[1-7]")?Integer.parseInt(span):1;
            }
        }
        if(consumed!=doc.select(".item-box").size()||consumed==0&&ITEM.matcher(html).find())throw incomplete();
        result.rows.sort(Comparator.comparingInt(r->r.startSection));
        return result;
    }

    public static String extractSjms(String str) {
        if(str.startsWith("classflow:table "))return "classflow:table";
        Matcher matcher = Pattern.compile("(?i)data-value\\s*=\\s*['\"]([A-Fa-f0-9]{32})['\"]").matcher(str);
        return matcher.find() ? matcher.group(1) : "";
    }

    public static String extractXnxq(String str) {
        Matcher matcher = Pattern.compile("xnxqid=\"\\+\"([0-9]{4}-[0-9]{4}-[0-9])").matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        Matcher matcher2 = Pattern.compile("([0-9]{4}-[0-9]{4}-[0-9])").matcher(str);
        return matcher2.find() ? matcher2.group(1) : "";
    }

    public static String extractFirstWeekDate(String str) {
        Matcher matcher = Pattern.compile("(?i)<option\\b[^>]*?\\svalue\\s*=\\s*['\"]([0-9]{4}-[0-9]{2}-[0-9]{2})['\"][^>]*>\\s*第一周").matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        Matcher matcher2 = Pattern.compile("(?i)<option\\b[^>]*?\\svalue\\s*=\\s*['\"]([0-9]{4}-[0-9]{2}-[0-9]{2})['\"]").matcher(str);
        return matcher2.find() ? matcher2.group(1) : "";
    }

    public static List<WeekInfo> extractWeeks(String str) {
        List<WeekInfo> arrayList = new ArrayList<>();
        Matcher matcher = Pattern.compile("(?i)<option\\b[^>]*?\\svalue\\s*=\\s*['\"]([0-9]{4}-[0-9]{2}-[0-9]{2})['\"][^>]*>\\s*第([0-9一二三四五六七八九十两]+)周").matcher(str);
        int i = 0;
        while (matcher.find()) {
            i++;
            WeekInfo weekInfo = new WeekInfo();
            weekInfo.index = i;
            weekInfo.date = matcher.group(1);
            weekInfo.label = "第" + matcher.group(2) + "周";
            arrayList.add(weekInfo);
        }
        return arrayList;
    }

    public static int currentWeekIndex(List<WeekInfo> list, String str) {
        int i = 0;
        if (list == null || list.isEmpty() || str == null || str.isEmpty()) {
            return 0;
        }
        for (WeekInfo weekInfo : list) {
            if (weekInfo.date.compareTo(str) <= 0) {
                i = weekInfo.index;
            }
        }
        return i;
    }

    public static boolean weekIncluded(String str, int i) {
        return ClassRules.included(str,i);
    }
}
