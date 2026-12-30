package com.hltz.classreminder;

import java.io.IOException;

// Android keeps the original Huali client in classes.dex.
public final class SchoolClient extends CampusClient {
    private final LoginClient original;
    private boolean verification;
    private WebResult verified;
    private final int school;
    private String tableHome;
    public static void checkPage(String html)throws IOException{
        if(isTablePortal(html))throw new TableLogin(new java.net.URL("https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx"));
        checkHuali(html,false);
    }
    public static void checkResponse(String html)throws IOException{
        checkHuali(html,true);
    }
    public boolean browserSync(){return verification;}
    public SchoolClient(int school){
        super(school, bytes->android.util.Base64.encodeToString(bytes,2));
        this.school=school;
        original=school==0?new LoginClient():null;
    }
    @Override public String login(String user,String password)throws IOException{
        if(!PrivateStore.available())throw new IOException("请先解锁设备并重启应用");
        if(original==null){
            try{return super.login(user,password);}
            catch(TableLogin site){tableHome=site.home;verification=true;return "";}
        }
        try{return original.login(user,password);}
        catch(TableLogin site){tableHome=site.home;verification=true;return "";}
        catch(VerificationRequired failure){
            verification=true;
            return "";
        }
    }
    @Override public String fetchMainNew()throws IOException{
        if(verification){
            verified=tableHome==null?HualiWeb.login("all"):HualiWeb.login("all",school,tableHome);
            return verified.main;
        }
        return original==null?super.fetchMainNew():original.fetchMainNew();
    }
    @Override public String fetchKbHtml(String mode,String term,String date)throws IOException{
        if(verification){
            if(verified!=null && date.equals("all"))return verified.html;
            if(tableHome!=null)throw new IOException("乘方请同步整学期课表");
            WebResult result=HualiWeb.login(date);
            if(!term.equals(ScheduleParser.extractXnxq(result.main)))throw new IOException("学期已变化，请重新同步");
            return result.html;
        }
        String html=original==null?super.fetchKbHtml(mode,term,date):original.fetchKbHtml(mode,term,date);
        if(!date.equals("all")){
            ScheduleParser.KbResult page=ScheduleParser.parseKbHtml(html);
            if(page.rows.isEmpty()||page.courses.isEmpty()&&html.contains("item-box"))
                throw new IOException("未识别到有效周课表");
        }
        return html;
    }
    // Called only by full account sync, never by the weekly refresh worker.
    public void syncHualiGrades(MainActivity host,Object job,String account){
        if(original==null||tableHome!=null||!AccountPanel.current(job))return;
        try{
            java.util.List<Score> rows=verified!=null?verified.grades:ScoreParser.parse(fetchScores(""));
            if(!ScoreSnapshot.usable(rows))throw verified!=null?verified.failure():new IOException("未读取到完整课表和成绩");
            String snapshot=new ScoreSnapshot(System.currentTimeMillis(),rows).encode(account);
            host.runOnUiThread(()->{
                android.content.SharedPreferences prefs=Schools.prefs(host);
                if(AccountPanel.current(job)&&account.equals(Schools.owner(prefs)))
                    prefs.edit().putString("grades.v1",snapshot).apply();
            });
        }catch(Exception e){
            if(AccountPanel.current(job))UpdateCheck.failure(host,Feedback.Operation.GRADES,e);
        }
    }
    @Override public String fetchScores(String term)throws IOException{
        if(tableHome!=null)return HualiWeb.login("grades",school,tableHome).html;
        if(verification)return HualiWeb.login("grades").html;
        if(original==null)return super.fetchScores(term);
        String html=original.fetchScores(term);
        return term.isEmpty()?completeScores(original.scoreTerms,html,original::fetchScores):html;
    }
}
