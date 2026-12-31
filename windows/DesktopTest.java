package com.hltz.classreminder;
import javax.swing.*;
import java.awt.*;
import java.awt.image.*;
import java.nio.file.*;
import javax.imageio.ImageIO;
import java.time.*;
class DesktopTest {
    static void shot(DesktopApp app,Path path)throws Exception{
        app.validate();BufferedImage pic=new BufferedImage(app.getWidth(),app.getHeight(),BufferedImage.TYPE_INT_RGB);
        Graphics2D g=pic.createGraphics();app.getContentPane().printAll(g);g.dispose();ImageIO.write(pic,"png",path.toFile());
    }
    static JButton find(Container root,String label){
        for(Component c:root.getComponents()){
            if(c instanceof JButton b&&b.getText().equals(label))return b;
            if(c instanceof Container p){JButton b=find(p,label);if(b!=null)return b;}
        }
        return null;
    }
    public static void main(String[] args)throws Exception{
        Path dir=Path.of(args[0]);Path file=dir.resolve("test.properties");
        String encrypted=Services.protect("测试123");
        assert !encrypted.contains("测试")&&new String(Services.unlock(encrypted)).equals("测试123");
        String release="{tag_name:'windows-v1.2.0',assets:[{state:'uploaded',size:10,browser_download_url:'https://github.com/YuNaiAFK/ClassFlow/releases/download/windows-v1.2.0/ClassFlow-Windows-1.2.0-x64.exe'}]}";
        var releases=new org.json.JSONArray("["+release+",{tag_name:'v9.0.0'},{prerelease:true,tag_name:'windows-v3.0.0'}]");
        assert Services.newest(releases).version().equals("1.2.0");
        assert Services.newest(new org.json.JSONArray("["+release.replace("github.com","example.com")+"]"))==null;
        Path legacy=dir.resolve("legacy.properties");
        Files.writeString(legacy,"start=2026-01-05\nowner=example_user\nremote=1\nremote0.name=example_course\ngrades=1\ng0.name=example_grade\n");
        Planner migrated=new Planner(legacy);
        assert !Files.readString(legacy).contains("example_");
        Planner reopened=new Planner(legacy);
        assert reopened.get("owner").equals("example_user")&&reopened.remote.getFirst().name.equals("example_course");
        assert reopened.scores.getFirst().name.equals("example_grade");
        reopened.clear();reopened.rollback();assert reopened.remote.size()==1&&reopened.scores.size()==1;
        Path damaged=dir.resolve("unreadable.properties");
        String saved="ClassFlow-DPAPI-1:invalid!";
        Files.writeString(damaged,saved);
        try{new Planner(damaged);throw new AssertionError("damaged data not rejected");}
        catch(java.io.IOException expected){assert Files.readString(damaged).equals(saved);}
        Path backup=Planner.archive(damaged);
        assert Files.readString(backup).equals(saved)&&Files.notExists(damaged);
        Planner model=new Planner(file);
        model.start=LocalDate.now().with(DayOfWeek.MONDAY).minusWeeks(3);
        for(int i=0;i<5;i++){
            Course c=new Course();c.name=new String[]{"高等数学","大学英语","数据结构与算法","体育","计算机网络"}[i];c.room="教学楼 "+(201+i);c.weeks=Planner.weeks("1-6,8");c.dayOfWeek=i+1;c.startSection=1+(i%3)*2;c.endSection=c.startSection+1;model.local.add(c);
        }
        Score s=new Score();s.name="大学英语";s.credit="3";s.gpa="4";s.term="2026-2027-1";s.score="95";model.scores.add(s);
        model.save();Planner db=new Planner(file);assert db.at(4,1,1).size()==1&&db.at(7,1,1).isEmpty()&&db.scores.size()==1;
        // A regular file cannot contain a child path. Force a real failed save.
        Planner blocked=new Planner(file.resolve("cannot-write.properties"));
        blocked.put("owner","original");blocked.scores.add(s);
        Planner previous=blocked.snapshot();
        blocked.clear();blocked.put("owner","replacement");
        try{blocked.saveOrRestore(previous);throw new AssertionError("expected write failure");}
        catch(java.io.IOException expected){assert expected.getMessage().equals("本地保存失败");}
        assert blocked.get("owner").equals("original")&&blocked.scores.size()==1;
        Planner testCopy=db.snapshot();
        testCopy.put("webOwner","demo");testCopy.put("school",3);
        Planner prior=testCopy.snapshot();
        testCopy.clear();
        assert testCopy.get("webOwner").isEmpty()&&testCopy.scores.isEmpty();
        testCopy.restore(prior);
        assert testCopy.scores.size()==1&&testCopy.get("webOwner").equals("demo");
        SwingUtilities.invokeAndWait(()->{
            DesktopApp a=new DesktopApp(db);
            try{
                a.week=4;
                assert db.on("refresh")&&db.on("weekend")&&db.on("updates");
                assert db.at(0,1,1).size()==1;
                assert Services.csv(db.scores).contains("大学英语");
                LocalDateTime time=db.start.atTime(8,10);
                db.put("rain",true);
                a.services.forecast=Services.parseWeather("{hourly:{time:['"+db.start+"T09:00'],precipitation_probability:[70]}}");
                assert a.services.due(time.minusMinutes(1)).size()==1;
                assert a.services.due(time).size()==1&&a.services.due(time).isEmpty();
                Course sample=db.local.removeFirst();db.remote.add(sample);
                for(int i=0;i<5;i++){
                    db.put("school",i);a.services.sent.clear();
                    assert a.services.place()==WeatherPlace.values()[i];
                    assert a.services.due(time.minusMinutes(40)).size()==1;
                    assert a.services.due(time.minusMinutes(40)).isEmpty();
                    assert a.services.due(time).size()==1;
                    assert a.services.due(time).isEmpty();
                }
                db.put("slot1","00:10");db.put("rain",false);a.services.sent.clear();
                LocalDateTime beforeMonday=db.start.atStartOfDay().minusMinutes(5);
                assert a.services.due(beforeMonday).getFirst().contains("明天");
                assert a.services.due(beforeMonday.plusMinutes(6)).isEmpty();
                db.p.remove("slot1");
                sample.startSection=13;sample.endSection=14;
                db.put("rain",false);
                LocalDateTime late=db.start.atTime(21,10);
                assert a.services.due(late).isEmpty();
                db.put("slot13","21:30-22:30");
                assert a.services.due(late).size()==1;
                db.put(a.services.bellKey(13),"22:00");
                assert a.services.due(late.plusMinutes(30)).size()==1;
                db.p.remove(a.services.bellKey(13));db.p.remove("slot13");
                sample.startSection=1;sample.endSection=2;
                db.put("rainPlace",WeatherPlace.choice(6));
                assert a.services.place()==WeatherPlace.CHAOHU;
                db.put("rainPlace","");db.put("school",0);
                db.remote.clear();db.local.addFirst(sample);a.services.sent.clear();
                db.put("rain",false);
                assert a.services.due(time.minusMinutes(40)).isEmpty();
                find(a,"周日").doClick();assert new Planner(file).days()==63;
                find(a,"周日").doClick();assert db.days()==127;
                a.setSize(1100,720);a.addNotify();shot(a,dir.resolve("week.png"));
                JComboBox<String> schools=new JComboBox<>(DesktopApp.SCHOOLS);
                JTextField user=new JTextField("test");JPasswordField pass=new JPasswordField("sample");
                JPanel login=a.schoolForm(schools,user,pass);
                assert pass.getParent().isVisible();
                schools.setSelectedIndex(1);
                assert find(login,"智慧韩园 · 统一身份认证")==null;
                assert !pass.getParent().isVisible()&&!a.remember.isVisible();
                assert user.getText().isEmpty()&&pass.getPassword().length==0;
                JDialog hstcPreview=new JDialog(a);
                hstcPreview.setContentPane(login);hstcPreview.pack();
                BufferedImage hstc=new BufferedImage(login.getWidth(),login.getHeight(),BufferedImage.TYPE_INT_RGB);
                Graphics2D hstcGraphics=hstc.createGraphics();
                login.printAll(hstcGraphics);hstcGraphics.dispose();
                ImageIO.write(hstc,"png",dir.resolve("hstc.png").toFile());hstcPreview.dispose();
                schools.setSelectedIndex(CampusClient.NEPU);
                assert user.getText().isEmpty()&&pass.getPassword().length==0&&!pass.getParent().isVisible();
                assert schools.getSelectedItem().toString().contains("东北石油大学");
                schools.setSelectedIndex(CampusClient.HFZY);
                assert schools.getSelectedItem().toString().contains("合肥职业技术学院");
                assert !pass.getParent().isVisible()&&!a.remember.isVisible();
                schools.setSelectedIndex(CampusClient.CUSTOM);
                assert !a.manualVpn.isSelected();
                a.manualVpn.doClick();
                assert a.manualVpn.isSelected();
                JDialog loginPreview=new JDialog(a);
                loginPreview.setContentPane(login);loginPreview.pack();
                BufferedImage image=new BufferedImage(login.getWidth(),login.getHeight(),BufferedImage.TYPE_INT_RGB);
                Graphics2D loginGraphics=image.createGraphics();
                login.printAll(loginGraphics);loginGraphics.dispose();
                ImageIO.write(image,"png",dir.resolve("login.png").toFile());loginPreview.dispose();
                assert !pass.getParent().isVisible()&&!a.remember.isVisible();
                schools.setSelectedIndex(0);assert pass.getParent().isVisible();
                find(a,"›").doClick();assert a.week==5;
                find(a,"成绩查询").doClick();assert a.tab==1;shot(a,dir.resolve("scores.png"));
                find(a,"偏好设置").doClick();assert a.tab==2;
                assert find(a,"问题反馈")!=null;shot(a,dir.resolve("feedback.png"));
                a.monday.setText("未完成");a.size.setValue(18);
                find(a,"深色").doClick();
                assert a.dark && new Planner(file).get("theme").equals("dark");
                assert a.monday.getText().equals("未完成") && a.size.getValue().equals(18);
                assert a.monday.getBackground().getRed()<100 && a.monday.getForeground().getRed()>200;
                shot(a,dir.resolve("dark-settings.png"));
                assert find(a,"设置作息时间")!=null;
                JTextField[] inputs=new JTextField[ClassRules.MAX+1];
                JPanel bells=a.bellFields(inputs);
                assert inputs[13]!=null&&inputs[30]!=null;
                bells.setSize(520,bells.getPreferredSize().height);bells.doLayout();
                BufferedImage preview=new BufferedImage(520,390,BufferedImage.TYPE_INT_RGB);
                Graphics2D graphics=preview.createGraphics();
                graphics.setColor(a.paper);graphics.fillRect(0,0,520,390);
                bells.printAll(graphics);graphics.dispose();ImageIO.write(preview,"png",dir.resolve("bells.png").toFile());
                a.navigate(1);shot(a,dir.resolve("dark-grades.png"));
                a.navigate(2);find(a,"浅色").doClick();
                assert !a.dark && new Planner(file).get("theme").equals("light");
                assert a.monday.getBackground().getRed()>200 && a.monday.getForeground().getRed()<100;
                assert a.size.getValue().equals(14);
                shot(a,dir.resolve("light-settings.png"));
                find(a,"深色").doClick();find(a,"浅色").doClick();
                a.status="同步失败";a.navigate(0);assert find(a,"问题反馈")!=null;a.status="";
                db.put("theme","dark");a.theme();a.navigate(0);shot(a,dir.resolve("night.png"));
                db.local.clear();db.put("theme","light");a.theme();a.draw();shot(a,dir.resolve("empty.png"));
            }catch(Exception e){throw new RuntimeException(e);}finally{a.dispose();}
        });
        System.out.println("Desktop tests passed");
    }
}
