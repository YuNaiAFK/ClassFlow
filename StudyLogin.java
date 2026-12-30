package com.hltz.classreminder;
import android.app.AlertDialog;
import android.text.InputType;
import android.widget.*;

public final class StudyLogin {
    public static void prompt(ChaoxingActivity a){
        LinearLayout fields=new LinearLayout(a);
        fields.setOrientation(LinearLayout.VERTICAL);
        int pad=Math.round(22*a.getResources().getDisplayMetrics().density);
        fields.setPadding(pad,0,pad,0);
        EditText user=new EditText(a),password=new EditText(a);
        user.setHint("學習通帳號");user.setSingleLine(true);user.setText(a.sessionUser);
        password.setHint("密碼");password.setSingleLine(true);
        password.setInputType(InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_VARIATION_PASSWORD);
        password.setSaveEnabled(false);
        fields.addView(user);fields.addView(password);
        AlertDialog dialog=new AlertDialog.Builder(a).setTitle("登入學習通")
            .setView(fields).setNegativeButton("取消",null).setPositiveButton("查詢作業",null).create();
        dialog.show();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v->{
            String name=user.getText().toString().trim();
            if(name.isEmpty()){user.setError("請輸入帳號");return;}
            if(password.length()==0){password.setError("請輸入密碼");return;}
            a.sessionUser=name;a.sessionPass=password.getText().toString();
            dialog.dismiss();a.startLoad();
        });
    }
}
