package com.hltz.classreminder;

import android.app.AlertDialog;
import android.view.*;
import android.widget.*;
import java.util.List;

public final class ScoreFilter {
    private final ScoreActivity page;
    private final TextView choice, summary;
    private final Button export;
    private int selected;
    ScoreFilter(ScoreActivity page,Shell ui,ViewGroup body){
        this.page=page;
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
        reset(page.scores);
    }
    void reset(List<Score> rows){
        ScoreTerms model=new ScoreTerms(rows);
        selected=0;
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
                    page.renderList();
                    summary.setText("共 "+rows.size()+" 门课程，点击条目可看详情。");
                    export.setText(index==0?"导出成绩 CSV":"导出筛选结果 CSV");
                    dialog.dismiss();
                }).setNegativeButton("取消",null).show();
        });
    }
}
