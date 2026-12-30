package com.hltz.classreminder;

/* JADX INFO: loaded from: classes.dex */
public class Course {
    public int dayOfWeek;
    public int endSection;
    public int startSection;
    public String name = "";
    public String teacher = "";
    public String room = "";
    public String weeks = "";

    public String toString() {
        return "周" + this.dayOfWeek + " 第" + this.startSection + "-" + this.endSection + "节  " + this.name + (this.room.isEmpty() ? "" : "  @" + this.room);
    }
}
