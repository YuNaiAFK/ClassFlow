package com.hltz.classreminder;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

final class ScoreStats {
    final String average, credits, counted;
    private static BigDecimal number(String raw){
        if(raw==null)return null;
        String s=raw.trim().replace('．','.');
        return s.matches("[0-9]+(?:[.][0-9]+)?")?new BigDecimal(s):null;
    }
    ScoreStats(List<Score> rows){
        BigDecimal total=BigDecimal.ZERO, weight=BigDecimal.ZERO, sum=BigDecimal.ZERO;
        boolean hasCredit=false;
        for(Score row:rows){
            BigDecimal credit=number(row.credit);
            if(credit==null)continue;
            hasCredit=true;
            total=total.add(credit);
            BigDecimal points=number(row.gpa);
            if(points==null)continue;
            weight=weight.add(credit);
            sum=sum.add(points.multiply(credit));
        }
        credits=hasCredit?total.stripTrailingZeros().toPlainString():"—";
        counted=weight.stripTrailingZeros().toPlainString();
        average=weight.signum()==0?"—":sum.divide(weight,2,RoundingMode.HALF_UP).toPlainString();
    }
}
