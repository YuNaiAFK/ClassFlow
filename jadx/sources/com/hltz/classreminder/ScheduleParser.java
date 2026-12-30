package com.hltz.classreminder;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class ScheduleParser {

    public static class KbResult {
        public List<Course> courses = new ArrayList();
        public List<KbRow> rows = new ArrayList();
        public String remark = "";
    }

    public static class KbRow {
        public int endSection;
        public int startSection;
        public String timeText = "";
        public String label = "";
    }

    public static KbResult parseKbHtml(String str) {
        KbResult kbResult = new KbResult();
        if (str == null || str.isEmpty()) {
            return kbResult;
        }
        ArrayList<Course> arrayList = new ArrayList();
        Matcher matcher = Pattern.compile("<tr[^>]*>(.*?)</tr>", 32).matcher(str);
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            ArrayList arrayList2 = new ArrayList();
            Matcher matcher2 = Pattern.compile("<td[^>]*>(.*?)</td>", 32).matcher(strGroup);
            while (matcher2.find()) {
                arrayList2.add(matcher2.group(1));
            }
            if (arrayList2.size() >= 2) {
                String strStripTags = stripTags((String) arrayList2.get(0));
                if (strStripTags.startsWith("备注")) {
                    kbResult.remark = stripTags((String) arrayList2.get(1));
                } else {
                    int[] secText = parseSecText(strStripTags);
                    if (secText[0] > 0) {
                        KbRow kbRow = new KbRow();
                        kbRow.startSection = secText[0];
                        kbRow.endSection = secText[1];
                        kbRow.timeText = extractTime(strStripTags);
                        kbRow.label = secText[0] + "-" + secText[1] + "节";
                        if (!hasRow(kbResult.rows, kbRow.startSection, kbRow.endSection)) {
                            kbResult.rows.add(kbRow);
                        }
                    }
                    for (int i = 1; i < arrayList2.size() && i <= 7; i++) {
                        String str2 = (String) arrayList2.get(i);
                        if (str2 != null && str2.contains("item-box")) {
                            String strFirstMatch = firstMatch(str2, "教师：([^<]*)</p>");
                            String strFirstMatch2 = firstMatch(str2, "<p>教师：([^<]*)</p>");
                            if (!strFirstMatch2.isEmpty()) {
                                strFirstMatch = strFirstMatch2;
                            }
                            Iterator<String> it = splitBlocks(str2).iterator();
                            while (it.hasNext()) {
                                Course block = parseBlock(it.next());
                                if (block != null) {
                                    if (block.teacher.isEmpty()) {
                                        block.teacher = strFirstMatch;
                                    }
                                    if (block.startSection <= 0) {
                                        block.startSection = secText[0];
                                        block.endSection = secText[1];
                                    }
                                    if (block.dayOfWeek <= 0) {
                                        block.dayOfWeek = i;
                                    }
                                    arrayList.add(block);
                                }
                            }
                        }
                    }
                }
            }
        }
        kbResult.rows.sort(new Comparator() { // from class: com.hltz.classreminder.ScheduleParser$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return Integer.compare(((ScheduleParser.KbRow) obj).startSection, ((ScheduleParser.KbRow) obj2).startSection);
            }
        });
        ArrayList arrayList3 = new ArrayList();
        HashSet hashSet = new HashSet();
        for (Course course : arrayList) {
            if (hashSet.add(course.name + "|" + course.dayOfWeek + "|" + course.startSection + "|" + course.endSection + "|" + course.room + "|" + course.weeks)) {
                arrayList3.add(course);
            }
        }
        kbResult.courses = arrayList3;
        return kbResult;
    }

    private static boolean hasRow(List<KbRow> list, int i, int i2) {
        for (KbRow kbRow : list) {
            if (kbRow.startSection == i && kbRow.endSection == i2) {
                return true;
            }
        }
        return false;
    }

    private static String extractTime(String str) {
        Matcher matcher = Pattern.compile("(\\d{1,2}:\\d{2})\\s*[-~—]\\s*(\\d{1,2}:\\d{2})").matcher(str);
        if (matcher.find()) {
            return matcher.group(1) + "-" + matcher.group(2);
        }
        Matcher matcher2 = Pattern.compile("(\\d{1,2}:\\d{2})").matcher(str);
        return matcher2.find() ? matcher2.group(1) : "";
    }

    private static List<String> splitBlocks(String str) {
        ArrayList arrayList = new ArrayList();
        Matcher matcher = Pattern.compile("<div[^>]*class='item-box'[^>]*>", 32).matcher(str);
        ArrayList arrayList2 = new ArrayList();
        while (matcher.find()) {
            arrayList2.add(Integer.valueOf(matcher.start()));
        }
        int i = 0;
        while (i < arrayList2.size()) {
            int iIntValue = ((Integer) arrayList2.get(i)).intValue();
            i++;
            arrayList.add(str.substring(iIntValue, i < arrayList2.size() ? ((Integer) arrayList2.get(i)).intValue() : str.length()));
        }
        return arrayList;
    }

    private static Course parseBlock(String str) {
        Course course = new Course();
        Matcher matcher = Pattern.compile("<p>([^<]*)</p>", 32).matcher(str);
        if (matcher.find()) {
            course.name = matcher.group(1).trim();
        }
        if (course.name.isEmpty()) {
            return null;
        }
        int[] secText = parseSecText(str);
        course.startSection = secText[0];
        course.endSection = secText[1];
        course.room = cleanRoom(firstMatch(str, "item1\\.png'>([^<]*)</span>"));
        course.weeks = firstMatch(str, "item3\\.png'>([^<]*)</span>");
        if (course.weeks.isEmpty()) {
            course.weeks = firstMatch(str, "第[0-9,，\\-]+周");
        }
        String strFirstMatch = firstMatch(str, "星期(.)");
        if (strFirstMatch.isEmpty()) {
            strFirstMatch = firstMatch(str, "周(.)");
        }
        course.dayOfWeek = dayOfWeek(strFirstMatch);
        return course;
    }

    private static int[] parseSecText(String str) {
        Matcher matcher = Pattern.compile("(\\d{1,2})\\s*~\\s*(\\d{1,2})\\s*(?:小)?节").matcher(str);
        if (matcher.find()) {
            try {
                return new int[]{Integer.parseInt(matcher.group(1)), Integer.parseInt(matcher.group(2))};
            } catch (Exception e) {
            }
        }
        Matcher matcher2 = Pattern.compile("\\((\\d{1,2})\\s*[,，]\\s*(\\d{1,2})\\s*小节\\)").matcher(str);
        if (matcher2.find()) {
            try {
                return new int[]{Integer.parseInt(matcher2.group(1)), Integer.parseInt(matcher2.group(2))};
            } catch (Exception e2) {
            }
        }
        Matcher matcher3 = Pattern.compile("(\\d{1,2})\\s*[,，]\\s*(\\d{1,2})\\s*小节").matcher(str);
        if (matcher3.find()) {
            try {
                return new int[]{Integer.parseInt(matcher3.group(1)), Integer.parseInt(matcher3.group(2))};
            } catch (Exception e3) {
            }
        }
        return new int[]{0, 0};
    }

    private static int dayOfWeek(String str) {
        String[] strArr = {"一", "二", "三", "四", "五", "六", "日"};
        for (int i = 0; i < 7; i++) {
            if (str != null && str.contains(strArr[i])) {
                return i + 1;
            }
        }
        return 0;
    }

    private static String stripTags(String str) {
        return str == null ? "" : str.replaceAll("<[^>]+>", " ").replace("&nbsp;", " ").trim();
    }

    private static String firstMatch(String str, String str2) {
        Matcher matcher = Pattern.compile(str2, 32).matcher(str);
        return matcher.find() ? matcher.group(1).trim() : "";
    }

    private static String cleanRoom(String str) {
        return str == null ? "" : str.replace("&nbsp;", " ").trim();
    }

    public static String extractSjms(String str) {
        Matcher matcher = Pattern.compile("data-value=\"([A-Fa-f0-9]{32})\"").matcher(str);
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
        Matcher matcher = Pattern.compile("<option value=\"([0-9]{4}-[0-9]{2}-[0-9]{2})\"[^>]*>\\s*第一周").matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        Matcher matcher2 = Pattern.compile("<option value=\"([0-9]{4}-[0-9]{2}-[0-9]{2})\"").matcher(str);
        return matcher2.find() ? matcher2.group(1) : "";
    }

    public static List<WeekInfo> extractWeeks(String str) {
        ArrayList arrayList = new ArrayList();
        Matcher matcher = Pattern.compile("<option value=\"([0-9]{4}-[0-9]{2}-[0-9]{2})\"[^>]*>\\s*第([0-9一二三四五六七八九十两]+)周").matcher(str);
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
        if (str == null || str.trim().isEmpty()) {
            return true;
        }
        Matcher matcher = Pattern.compile("第([0-9,，\\-]+)周").matcher(str);
        if (!matcher.find()) {
            return true;
        }
        for (String str2 : matcher.group(1).split("[,，]")) {
            String strTrim = str2.trim();
            if (!strTrim.isEmpty()) {
                if (strTrim.contains("-")) {
                    String[] strArrSplit = strTrim.split("-");
                    try {
                        int i2 = Integer.parseInt(strArrSplit[0].trim());
                        int i3 = Integer.parseInt(strArrSplit[1].trim());
                        if (i >= i2 && i <= i3) {
                            return true;
                        }
                    } catch (Exception e) {
                    }
                } else {
                    try {
                        if (Integer.parseInt(strTrim) == i) {
                            return true;
                        }
                    } catch (Exception e2) {
                    }
                }
            }
        }
        return false;
    }
}
