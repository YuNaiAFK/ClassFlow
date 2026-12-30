package com.hltz.classreminder;

import java.io.IOException;

// Android keeps the original Huali client in classes.dex.
public final class SchoolClient extends CampusClient {
    private final LoginClient original;
    private boolean verification;
    private WebResult verified;
    public static void checkPage(String html)throws IOException{
        checkHuali(html,false);
    }
    public static void checkResponse(String html)throws IOException{
        checkHuali(html,true);
    }
    public boolean browserSync(){return verification;}
    public SchoolClient(int school){
        super(school, bytes->android.util.Base64.encodeToString(bytes,2));
        original=school==0?new LoginClient():null;
    }
    @Override public String login(String user,String password)throws IOException{
        if(original==null)return super.login(user,password);
        try{return original.login(user,password);}
        catch(VerificationRequired failure){
            verification=true;
            return "";
        }
    }
    @Override public String fetchMainNew()throws IOException{
        if(verification){
            verified=HualiWeb.login("all");
            return verified.main;
        }
        return original==null?super.fetchMainNew():original.fetchMainNew();
    }
    @Override public String fetchKbHtml(String mode,String term,String date)throws IOException{
        if(verification){
            if(verified!=null && date.equals("all"))return verified.html;
            WebResult result=HualiWeb.login(date);
            if(!term.equals(ScheduleParser.extractXnxq(result.main)))throw new IOException("学期已变化，请重新同步");
            return result.html;
        }
        return original==null?super.fetchKbHtml(mode,term,date):original.fetchKbHtml(mode,term,date);
    }
    @Override public String fetchScores(String term)throws IOException{
        if(verification)return HualiWeb.login("grades").html;
        return original==null?super.fetchScores(term):original.fetchScores(term);
    }
}
