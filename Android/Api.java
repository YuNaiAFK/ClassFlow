package com.hltz.classreminder;
// Compile-time declarations only; implementations live in the original dex.
import android.content.Context;
import java.util.List;
class MainActivity extends android.app.Activity {
    AccountPanel accountPanel;
    android.widget.EditText etAccount,etPassword;
    int selectedWeek;
    android.widget.Button btnSync;
    native void redrawWeek();
}
class Store {
    Store(Context c){}
    native String account(); native String password(); native String sjms(); native String xnxq();
    native List<ScheduleParser.KbRow> loadKbRows();
    native List<WeekInfo> loadWeeks(); native List<Course> loadCourses();
    native void saveWeeks(List<WeekInfo> weeks);
    native void saveKbMeta(List<ScheduleParser.KbRow> rows,String remark);
    native void setSemesterStart(String date);
    native void setLastSync(String date);
    native void setXnxq(String term);
    native void saveCourses(List<Course> courses);
}
class LoginClient {
    public java.util.Set<String> scoreTerms;
    native String fetchMainNew(); native String fetchScores(String term);
    native String login(String account,String password) throws java.io.IOException;
    native String fetchKbHtml(String sjms,String term,String date);
}
class WeatherClient { native java.util.Map<String,Integer> fetchHourlyProb(); }
class WeatherScheduler { static native int scheduleAll(Context context,java.util.Map<String,Integer> data); }
class ReminderScheduler { static native int scheduleAll(Context context); }

class ScoreActivity extends android.content.ContextWrapper {
    ScoreActivity(android.app.Activity host){super(host);}
    native android.view.View createPage();
    android.widget.Button btnQuery;
    List<Score> scores;
    ScoreFilter termFilter;
    native void renderList();
}
