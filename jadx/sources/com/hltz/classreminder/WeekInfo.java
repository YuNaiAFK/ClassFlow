package com.hltz.classreminder;

/* JADX INFO: loaded from: classes.dex */
public class WeekInfo {
    public int index;
    public String date = "";
    public String label = "";

    public String toString() {
        return this.label + (this.date.isEmpty() ? "" : "（" + this.date + "）");
    }
}
