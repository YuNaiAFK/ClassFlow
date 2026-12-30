package com.hltz.classreminder;

import java.io.IOException;

// Android keeps the original Huali client in classes.dex.
public final class SchoolClient extends CampusClient {
    private final LoginClient original;
    public SchoolClient(int school){
        super(school, bytes->android.util.Base64.encodeToString(bytes,2));
        original=school==0?new LoginClient():null;
    }
    @Override public String login(String user,String password)throws IOException{
        return original==null?super.login(user,password):original.login(user,password);
    }
    @Override public String fetchMainNew()throws IOException{
        return original==null?super.fetchMainNew():original.fetchMainNew();
    }
    @Override public String fetchKbHtml(String mode,String term,String date)throws IOException{
        return original==null?super.fetchKbHtml(mode,term,date):original.fetchKbHtml(mode,term,date);
    }
    @Override public String fetchScores(String term)throws IOException{
        return original==null?super.fetchScores(term):original.fetchScores(term);
    }
}
