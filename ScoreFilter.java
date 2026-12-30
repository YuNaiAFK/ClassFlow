package com.hltz.classreminder;

import android.app.AlertDialog;
import android.view.*;
import android.widget.*;
import java.util.List;

public final class ScoreFilter {
    private final ScoreActivity page;
    private final TextView choice, summary;
    private final Button export;
    private final LinearLayout stats;
    private final TextView average,credits,note;

    private TextView metric(Shell ui,LinearLayout line,String title){
        LinearLayout cell=ui.column();
        cell.setGravity(Gravity.CENTER_HORIZONTAL);
        TextView label=new TextView(page),value=new TextView(page);
        Shell.type(label,13,ui.ink);
        label.setText(title);
        Shell.type(value,25,ui.primary);
        value.setTypeface(android.graphics.Typeface.create("sans-serif-medium",0));
        value.setPadding(0,ui.dp(4),0,0);
        cell.addView(label);cell.addView(value);
        line.addView(cell,new LinearLayout.LayoutParams(0,-2,1));
        return value;
    }
    private void updateStats(List<Score> rows){
        stats.setVisibility(rows.isEmpty()?View.GONE:View.VISIBLE);
        ScoreStats data=new ScoreStats(rows);
        average.setText(data.average);
        credits.setText(data.credits);
        note.setText(data.average.equals("—")?"暂无可用于计算平均绩点的数据":
            "按学分加权 · 计入绩点计算的学分："+data.counted);
    }
    private int selected;
    private final android.content.SharedPreferences prefs;
    private final String account;
    private final TextView status;
    private long saved;
    private String stamp(){
        return new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm",java.util.Locale.CHINA)
            .format(new java.util.Date(saved));
    }
    void received(String owner,List<Score> result){
        if(!owner.equals(account) || !owner.equals(prefs.getString("account","")))return;
        if(!ScoreSnapshot.usable(result)){
            failed("未查到有效成绩");
            return;
        }
        ScoreSnapshot snapshot=new ScoreSnapshot(System.currentTimeMillis(),result);
        try{
            prefs.edit().putString("grades.v1",snapshot.encode(owner)).apply();
            saved=snapshot.time;
            status.setText("成绩已更新 · "+stamp());
        }catch(org.json.JSONException e){
            saved=0;
            status.setText("查询成功，但未能保存到本机");
        }
        page.scores.clear();
        page.scores.addAll(result);
        reset(page.scores);
        page.renderList();
    }
    void failed(String reason){
        status.setText(saved>0?"更新失败，显示本地成绩 · "+stamp():reason);
    }
    ScoreFilter(ScoreActivity page,Shell ui,ViewGroup body){
        this.page=page;
        prefs=page.getSharedPreferences("class_reminder",0);
        account=prefs.getString("account","");
        status=(TextView)body.getChildAt(2);
        ScoreSnapshot cached=ScoreSnapshot.read(account,prefs.getString("grades.v1",null));
        if(cached!=null){
            saved=cached.time;
            page.scores.addAll(cached.rows);
            status.setText("本地成绩 · 上次更新 "+stamp());
        }
        summary=(TextView)body.getChildAt(3);
        export=(Button)body.getChildAt(5);
        LinearLayout row=new LinearLayout(page);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(ui.dp(16),0,ui.dp(16),0);
        row.setBackground(ui.shape(ui.pill,22));
        TextView label=new TextView(page);
        Shell.type(label,14,ui.ink);label.setText("学期");
        row.addView(label);
        choice=new TextView(page);
        Shell.type(choice,15,ui.primary);
        choice.setGravity(Gravity.END|Gravity.CENTER_VERTICAL);
        row.addView(choice,new LinearLayout.LayoutParams(0,-2,1));
        LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(-1,ui.dp(48));
        params.setMargins(0,ui.dp(6),0,ui.dp(12));
        body.addView(row,3,params);
        stats=ui.column();
        stats.setBackground(ui.shape(ui.surface,18));
        stats.setPadding(ui.dp(8),ui.dp(16),ui.dp(8),ui.dp(12));
        LinearLayout line=new LinearLayout(page);
        stats.addView(line,-1,-2);
        average=metric(ui,line,"平均绩点");
        credits=metric(ui,line,"总学分");
        note=new TextView(page);
        Shell.type(note,12,ui.ink);
        note.setGravity(Gravity.CENTER);
        note.setPadding(0,ui.dp(10),0,0);
        stats.addView(note,-1,-2);
        LinearLayout.LayoutParams metrics=new LinearLayout.LayoutParams(-1,-2);
        metrics.bottomMargin=ui.dp(12);
        body.addView(stats,4,metrics);
        reset(page.scores);
    }
    void reset(List<Score> rows){
        if(!rows.isEmpty())summary.setText("共 "+rows.size()+" 门课程，点击条目可看详情。");
        ScoreTerms model=new ScoreTerms(rows);
        selected=0;
        updateStats(rows);
        View row=(View)choice.getParent();
        row.setEnabled(!rows.isEmpty());
        choice.setText(ScoreTerms.ALL+"  ▾");
        export.setText("导出成绩 CSV");
        row.setOnClickListener(v->{
            if(!export.isEnabled())return;
            new AlertDialog.Builder(page).setTitle("选择学期")
                .setSingleChoiceItems(model.options.toArray(new String[0]),selected,(dialog,index)->{
                    selected=index;
                    choice.setText(model.options.get(index)+"  ▾");
                    rows.clear();rows.addAll(model.select(index));
                    updateStats(rows);
                    page.renderList();
                    summary.setText("共 "+rows.size()+" 门课程，点击条目可看详情。");
                    export.setText(index==0?"导出成绩 CSV":"导出筛选结果 CSV");
                    dialog.dismiss();
                }).setNegativeButton("取消",null).show();
        });
    }
}

