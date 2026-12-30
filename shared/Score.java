package com.hltz.classreminder;

/* JADX INFO: loaded from: classes.dex */
public class Score {
    public String name = "";
    public String nature = "";
    public String credit = "";
    public String score = "";
    public String examType = "";
    public String term = "";
    public String gpa = "";

    public String toCsv() {
        return csv(this.name) + "," + csv(this.nature) + "," + csv(this.credit) + "," + csv(this.score) + "," + csv(this.examType) + "," + csv(this.term) + "," + csv(this.gpa);
    }

    private static String csv(String str) {
        if (str == null) {
            return "";
        }
        String strReplace = str.replace("\"", "\"\"");
        if (strReplace.contains(",") || strReplace.contains("\"") || strReplace.contains("\n")) {
            return "\"" + strReplace + "\"";
        }
        return strReplace;
    }
}
