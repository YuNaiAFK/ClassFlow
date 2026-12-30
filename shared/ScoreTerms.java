package com.hltz.classreminder;

import java.util.*;

final class ScoreTerms {
    static final String ALL="全部学期", UNKNOWN="未标明学期";
    private final List<Score> all;
    final List<String> options=new ArrayList<>();
    private static String term(Score s){
        String value=s.term==null?"":s.term.trim();
        return value.isEmpty() || value.equals("-") || value.equals("--")?UNKNOWN:value;
    }
    ScoreTerms(List<Score> rows){
        all=new ArrayList<>(rows);
        Set<String> terms=new TreeSet<>(Collections.reverseOrder());
        for(Score row:all)terms.add(term(row));
        options.add(ALL);
        boolean unknown=terms.remove(UNKNOWN);
        options.addAll(terms);
        if(unknown)options.add(UNKNOWN);
    }
    List<Score> select(int index){
        String chosen=options.get(index);
        List<Score> result=new ArrayList<>();
        for(Score row:all)if(index==0 || chosen.equals(term(row)))result.add(row);
        return result;
    }
}
