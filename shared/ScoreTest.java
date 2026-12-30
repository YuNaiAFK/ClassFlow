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
        String terms="<table id='dataList'><tr><th>开课学期</th><th>课程名称</th><th>成绩</th></tr>"
            +"<tr><td>2025-2026-2</td><td>数学</td><td>83</td></tr>"
            +"<tr><td>2026-2027-1</td><td>物理</td><td>95</td></tr>"
            +"<tr><td></td><td>体育</td><td>85</td></tr>"
            +"<tr><td>2026-2027-1</td><td>英语</td><td>87</td></tr></table>";
        List<Score> rows=ScoreParser.parse(terms);
        ScoreTerms filter=new ScoreTerms(rows);
        assert filter.options.equals(Arrays.asList("全部学期","2026-2027-1","2025-2026-2","未标明学期"));
        assert filter.select(0).equals(rows);
        rows.clear();rows.addAll(filter.select(1));
        assert rows.size()==2 && rows.get(1).toCsv().contains("英语") && rows.get(0).name.equals("物理");
        assert filter.select(2).get(0).name.equals("数学");
        assert filter.select(3).get(0).name.equals("体育");
        assert filter.select(0).size()==4;
        assert new ScoreTerms(Collections.emptyList()).select(0).isEmpty();
        String grades="<table id='dataList'><tr><th>学期</th><th>课程名称</th><th>学分</th><th>绩点</th></tr>"
            +"<tr><td>2</td><td>数学</td><td>3</td><td>4.0</td></tr>"
            +"<tr><td>2</td><td>英语</td><td>1.5</td><td>3</td></tr>"
            +"<tr><td>1</td><td>物理</td><td>1</td><td>0</td></tr>"
            +"<tr><td>1</td><td>体育</td><td>2</td><td>--</td></tr>"
            +"<tr><td>1</td><td>实验</td><td>-</td><td>4</td></tr></table>";
        ScoreTerms byTerm=new ScoreTerms(ScoreParser.parse(grades));
        ScoreStats all=new ScoreStats(byTerm.select(0)),second=new ScoreStats(byTerm.select(1)),first=new ScoreStats(byTerm.select(2));
        assert all.average.equals("3.00") && all.credits.equals("7.5") && all.counted.equals("5.5");
        assert second.average.equals("3.67") && second.credits.equals("4.5");
        assert first.average.equals("0.00") && first.credits.equals("3");
        assert new ScoreStats(byTerm.select(0)).average.equals("3.00");
        assert new ScoreStats(Collections.emptyList()).average.equals("—");
        assert new ScoreStats(result).average.equals("—") && new ScoreStats(result).credits.equals("3");
        System.out.println("Score tests passed");
    }
}
