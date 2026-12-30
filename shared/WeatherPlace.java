package com.hltz.classreminder;

public enum WeatherPlace {
    YUNFU("云浮 · 罗定","22.93","111.58"),
    CHAOZHOU("潮州","23.66","116.66"),
    GUANGZHOU("广州 · 白云","23.29","113.38"),
    DAQING("大庆","46.59","125.15"),
    HEFEI("合肥 · 新站","31.93","117.37"),
    CHAOHU("巢湖","31.62","117.88"),
    QINHUANGDAO("秦皇岛","39.94","119.60"),
    ZENGCHENG("广州 · 增城","23.29","113.87");

    public final String city,lat,lon;
    WeatherPlace(String city,String lat,String lon){this.city=city;this.lat=lat;this.lon=lon;}
    public static WeatherPlace resolve(int school,String choice){
        for(WeatherPlace p:values())if(p.name().equals(choice))return p;
        switch(school){
            case 1:return CHAOZHOU;
            case 2:return GUANGZHOU;
            case 3:return DAQING;
            case 4:return HEFEI;
            default:return YUNFU;
        }
    }
    public static String[] options(int school){
        String[] labels=new String[values().length+1];
        labels[0]="跟随学校（"+resolve(school,"").city+"）";
        for(WeatherPlace p:values())labels[p.ordinal()+1]=p.city;
        return labels;
    }
    public static String choice(int i){return i==0?"":values()[i-1].name();}
    public String open(){return "https://api.open-meteo.com/v1/forecast?latitude="+lat+"&longitude="+lon;}
    public String qweather(){return lon+","+lat;}
}
