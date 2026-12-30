package com.hltz.classreminder;
import java.util.*;
class ScoreTest {
    public static void main(String[] args){
        String html="<table id='dataList'><thead><tr><th>课程编号</th><th>课程 名称</th><th>成绩</th><th>课程类型</th><th>课程学分</th><th>成绩标识</th></tr></thead>"
            +"<tr><td>CS01</td><td><a>Java程序设计</a></td><td>92</td><td>专业课</td><td>3</td><td>正常</td></tr></table>";
        List<Score> result=ScoreParser.parse(html);
        assert result.size()==1;
        assert result.get(0).toCsv().startsWith("Java程序设计,专业课,3,92,"):result.get(0).toCsv();
        String reordered="<table><tr class='title'><td>课程性质</td><td>学分</td><td>课程名称</td><td>课程类别</td><td>总评成绩</td></tr>"
            +"<tr><td>必修</td><td>4</td><td>网络信息安全</td><td>专业课</td><td>88</td></tr></table>";
        assert ScoreParser.parse(reordered).get(0).toCsv().startsWith("网络信息安全,必修,4,88,");
        assert ScoreParser.parse(html.replace("课程 名称","课程")).get(0).name.equals("Java程序设计");
        assert ScoreParser.parse(null).isEmpty();
        System.out.println("Score tests passed");
    }
}
