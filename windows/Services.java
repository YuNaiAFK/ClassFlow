package com.hltz.classreminder;

import com.sun.jna.platform.win32.*;
import javax.swing.*;
import java.awt.*;
import java.awt.event.*;
import java.io.*;
import java.net.*;
import java.net.http.*;
import java.nio.file.*;
import java.time.*;
import java.util.*;
import java.util.List;
import org.json.*;

final class Services {
    final DesktopApp app;
    final Planner db;
    Services(DesktopApp a){app=a;db=a.db;}
    static String protect(String plain){
        byte[] bytes=plain.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        try{return Base64.getEncoder().encodeToString(Crypt32Util.cryptProtectData(bytes));}
        finally{Arrays.fill(bytes,(byte)0);}
    }
    static char[] unlock(String blob){
        byte[] bytes=Crypt32Util.cryptUnprotectData(Base64.getDecoder().decode(blob));
        try{return new String(bytes,java.nio.charset.StandardCharsets.UTF_8).toCharArray();}
        finally{Arrays.fill(bytes,(byte)0);}
    }
    static int reg(String path,String name,int fallback){
        try{return Advapi32Util.registryGetIntValue(WinReg.HKEY_CURRENT_USER,"Software\\Microsoft\\Windows\\"+path,name);}
        catch(RuntimeException|LinkageError e){return fallback;}
    }
    static boolean night(){return reg("CurrentVersion\\Themes\\Personalize","AppsUseLightTheme",1)==0;}
    static Color accent(boolean dark,Color fallback){
        int v=reg("DWM","AccentColor",0);
        if(v==0)return fallback;
        Color c=new Color(v&255,(v>>8)&255,(v>>16)&255);
        for(int i=0;i<12;i++){
            double y=.213*c.getRed()+.715*c.getGreen()+.072*c.getBlue();
            if(dark?y>=175:y<=95)break;
            c=dark?mix(c,Color.WHITE,.25):c.darker();
        }
        return c;
    }
    static Color mix(Color a,Color b,double t){
        return new Color((int)(a.getRed()*(1-t)+b.getRed()*t),(int)(a.getGreen()*(1-t)+b.getGreen()*t),(int)(a.getBlue()*(1-t)+b.getBlue()*t));
    }
    static String csv(List<Score> rows){
        StringBuilder out=new StringBuilder("\ufeff课程名称,课程性质,学分,成绩,考试类型,学期,绩点\r\n");
        for(Score s:rows){
            StringJoiner line=new StringJoiner(",");
            for(String field:List.of(s.name,s.nature,s.credit,s.score,s.examType,s.term,s.gpa)){
                String f=field.stripLeading();
                if(!f.isEmpty() && "=+-@".indexOf(f.charAt(0))>=0)field="'"+field;
                line.add("\""+field.replace("\"","\"\"")+"\"");
            }
            out.append(line).append("\r\n");
        }
        return out.toString();
    }
    Path destination(String name){
        JFileChooser chooser=new JFileChooser();chooser.setSelectedFile(new File(name));
        if(chooser.showSaveDialog(app)!=JFileChooser.APPROVE_OPTION)return null;
        Path path=chooser.getSelectedFile().toPath();
        if(!path.toString().toLowerCase(Locale.ROOT).endsWith(name.substring(name.lastIndexOf('.'))))path=Path.of(path+name.substring(name.lastIndexOf('.')));
        if(Files.exists(path)&&JOptionPane.showConfirmDialog(app,"文件已存在，确认覆盖？","另存为",0)!=0)return null;
        return path;
    }
    void export(List<Score> rows){
        Path path=destination("成绩-"+LocalDate.now()+".csv");
        if(path!=null)try{Files.writeString(path,csv(rows));app.message("成绩已导出至 "+path);}
        catch(IOException e){app.message("无法写入，请关闭占用文件的程序或更换位置。");}
    }

    static final HttpClient HTTP=HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).followRedirects(HttpClient.Redirect.NORMAL).build();
    static HttpRequest request(String url){
        return HttpRequest.newBuilder(URI.create(url)).timeout(Duration.ofSeconds(60)).header("User-Agent","ClassFlow-Windows").build();
    }
    static String json(String url)throws Exception{
        var response=HTTP.send(request(url),HttpResponse.BodyHandlers.ofString());
        if(response.statusCode()!=200)throw new IOException();
        return response.body();
    }
    record Release(String version,String file,String url,long size,String digest){}
    static Release newest(JSONArray list){
        Release best=null;
        for(Object item:list){
            JSONObject r=(JSONObject)item;
            String tag=r.optString("tag_name");
            if(!tag.matches("windows-v\\d+\\.\\d+\\.\\d+")||r.optBoolean("draft")||r.optBoolean("prerelease"))continue;
            String v=tag.substring(9);
            if(best!=null&&java.lang.module.ModuleDescriptor.Version.parse(v).compareTo(java.lang.module.ModuleDescriptor.Version.parse(best.version))<=0)continue;
            String file="ClassFlow-Windows-"+v+"-x64.exe";
            String url="https://github.com/YuNaiAFK/ClassFlow/releases/download/"+tag+"/"+file;
            for(Object raw:r.getJSONArray("assets")){
                JSONObject a=(JSONObject)raw;
                if(url.equals(a.optString("browser_download_url"))&&a.optLong("size")>0&&a.optString("state").equals("uploaded"))
                    best=new Release(v,file,url,a.getLong("size"),a.optString("digest"));
            }
        }
        return best;
    }
    boolean checking;
    void updates(boolean manual){
        if(checking){if(manual)app.message("正在检查更新…");return;}
        checking=true;
        new SwingWorker<Release,Void>(){
            protected Release doInBackground()throws Exception{
                return newest(new JSONArray(json("https://api.github.com/repos/YuNaiAFK/ClassFlow/releases?per_page=100")));
            }
            protected void done(){
                checking=false;
                try{
                    Release r=get();if(r==null)throw new IOException();
                    if(java.lang.module.ModuleDescriptor.Version.parse(r.version).compareTo(java.lang.module.ModuleDescriptor.Version.parse("1.1.10"))<=0){
                        if(manual)app.message("当前已是最新版本。");return;
                    }
                    if(JOptionPane.showConfirmDialog(app,"Windows "+r.version+" 正式版可用。现在下载单文件 EXE？","课表通更新",0)==0)download(r);
                }catch(Exception e){if(manual)app.message("无法检查更新，请稍后重试。");}
            }
        }.execute();
    }
    void download(Release r){
        Path dest=destination(r.file);if(dest==null)return;
        JDialog dialog=new JDialog(app,"正在下载 "+r.version,true);
        JProgressBar bar=new JProgressBar();bar.setStringPainted(true);
        SwingWorker<Void,Void> worker=new SwingWorker<>(){
            protected Void doInBackground()throws Exception{
                if(!r.digest.matches("sha256:[a-f0-9]{64}"))throw new IOException();
                Path tmp=Files.createTempFile(dest.getParent(),"ClassFlow",".part");
                try{
                    var md=java.security.MessageDigest.getInstance("SHA-256");
                    var resp=HTTP.send(request(r.url),HttpResponse.BodyHandlers.ofInputStream());
                    try(InputStream in=resp.body();OutputStream out=Files.newOutputStream(tmp)){
                        if(resp.statusCode()!=200)throw new IOException();
                        byte[] buf=new byte[65536];long total=0;
                        for(int n;(n=in.read(buf))!=-1;){
                            if(isCancelled())return null;
                            total+=n;if(total>r.size)throw new IOException();
                            out.write(buf,0,n);md.update(buf,0,n);setProgress((int)(100*total/r.size));
                        }
                        if(total!=r.size||!r.digest.equals("sha256:"+HexFormat.of().formatHex(md.digest())))throw new IOException();
                    }
                    if(!isCancelled())Files.move(tmp,dest,StandardCopyOption.REPLACE_EXISTING);
                }finally{Files.deleteIfExists(tmp);}
                return null;
            }
            protected void done(){
                dialog.dispose();if(isCancelled())return;
                try{get();app.message("已保存至 "+dest+"。退出当前版本后双击新文件运行。");}
                catch(Exception e){app.message("下载或校验失败，请重新检查更新并重试。");}
            }
        };
        worker.addPropertyChangeListener(e->bar.setValue(worker.getProgress()));
        dialog.setDefaultCloseOperation(WindowConstants.DO_NOTHING_ON_CLOSE);
        dialog.add(bar);dialog.add(app.button("取消",false,()->worker.cancel(true)),"South");
        dialog.setSize(360,125);dialog.setLocationRelativeTo(app);worker.execute();dialog.setVisible(true);
    }
    final Set<String> sent=new HashSet<>();
    Map<LocalDateTime,Integer> forecast=Map.of();
    long retry;
    TrayIcon tray;
    LocalDate today=LocalDate.now();
    static Map<LocalDateTime,Integer> parseWeather(String data){
        JSONObject hourly=new JSONObject(data).getJSONObject("hourly");
        JSONArray times=hourly.getJSONArray("time"),chance=hourly.getJSONArray("precipitation_probability");
        Map<LocalDateTime,Integer> result=new HashMap<>();
        for(int i=0;i<times.length();i++)result.put(LocalDateTime.parse(times.getString(i)),chance.optInt(i,0));
        return result;
    }
    void weatherSettings(){
        JTextField host=new JTextField(db.get("weatherHost"),24);
        JPasswordField key=new JPasswordField();
        JPanel fields=app.form("和风天气 API Host",host,"API KEY（仅本机加密保存）",key);
        Object[] choices={"保存","使用 Open-Meteo","取消"};
        int choice=JOptionPane.showOptionDialog(app,fields,"降雨数据源",-1,-1,null,choices,choices[0]);
        if(choice==0){
            String name=host.getText().strip().toLowerCase(Locale.ROOT);
            if(!name.matches("[a-z0-9-]+\\.[a-z0-9-]+\\.qweatherapi\\.com|[a-z0-9-]+\\.qweatherapi\\.com")||key.getPassword().length==0){
                app.message("请填写和风天气控制台提供的 API Host 和密钥。");return;
            }
            try{db.put("weatherKey",protect(new String(key.getPassword())));}
            catch(RuntimeException|LinkageError e){app.message("无法加密保存密钥。");return;}
            db.put("weatherHost",name);
        }else if(choice==1){db.p.remove("weatherHost");db.p.remove("weatherKey");}
        else return;
        retry=0;forecast=Map.of();app.save();app.draw();
    }
    static Map<LocalDateTime,Integer> qweather(String host,String encrypted,WeatherPlace place)throws Exception{
        if(!host.matches("[a-z0-9-]+(\\.[a-z0-9-]+)?\\.qweatherapi\\.com"))throw new IOException();
        HttpRequest req=HttpRequest.newBuilder(URI.create("https://"+host+"/v7/weather/24h?location="+place.qweather()))
            .timeout(Duration.ofSeconds(15)).header("X-QW-Api-Key",new String(unlock(encrypted))).build();
        try(var client=HttpClient.newBuilder().followRedirects(HttpClient.Redirect.NEVER).build()){
            var response=client.send(req,HttpResponse.BodyHandlers.ofByteArray());
            InputStream stream=new ByteArrayInputStream(response.body());
            if(response.headers().firstValue("Content-Encoding").orElse("").equals("gzip"))stream=new java.util.zip.GZIPInputStream(stream);
            var result=new HashMap<LocalDateTime,Integer>();
            for(Object item:new JSONObject(new String(stream.readAllBytes(),java.nio.charset.StandardCharsets.UTF_8)).getJSONArray("hourly")){
                var hour=(JSONObject)item;
                result.put(OffsetDateTime.parse(hour.getString("fxTime")).toLocalDateTime(),hour.getInt("pop"));
            }
            if(result.isEmpty())throw new IOException();
            return result;
        }
    }
    String weatherSource="Open-Meteo";
    WeatherPlace place(){return WeatherPlace.resolve(db.count("school"),db.get("rainPlace"));}
    WeatherPlace forecastPlace;
    void resetForecast(){
        retry=0;forecast=Map.of();forecastPlace=place();
        sent.removeIf(k->k.startsWith("rain"));
        if("true".equals(db.get("rain")))weather();
    }
    String outlook(){
        var h=LocalDateTime.now().withMinute(0).withSecond(0).withNano(0);
        int peak=-1;
        for(int n=0;n<6;n++)peak=Math.max(peak,forecast.getOrDefault(h.plusHours(n),-1));
        return place().city+(peak<0?" · 暂无降雨预报":" · 未来 6 小时最高降雨概率 "+peak+"%    /    "+weatherSource);
    }
    void weather(){
        WeatherPlace location=place();
        if(forecastPlace!=location){forecastPlace=location;forecast=Map.of();retry=0;}
        if(System.currentTimeMillis()<retry)return;
        retry=System.currentTimeMillis()+3600000;
        String host=db.get("weatherHost"),key=db.get("weatherKey");
        new SwingWorker<Map<LocalDateTime,Integer>,Void>(){
            String source="Open-Meteo";
            protected Map<LocalDateTime,Integer> doInBackground()throws Exception{
                if(!host.isBlank())try{
                    var data=qweather(host,key,location);source="和风天气";return data;
                }catch(Exception ignored){}
                return parseWeather(json(location.open()+"&hourly=precipitation_probability&timezone=Asia%2FShanghai&forecast_days=2"));
            }
            protected void done(){try{if(location==place()&&key.equals(db.get("weatherKey"))){forecast=get();weatherSource=source;if(app.tab==0)app.draw();}}catch(Exception e){retry=System.currentTimeMillis()+300000;}}
        }.execute();
    }
    String bellKey(int section){return "bell."+db.count("school")+"."+section;}
    String range(int section){
        String custom=db.get(bellKey(section)),raw=db.get("slot"+section);
        if(section%2==0&&custom.isBlank()&&raw.isBlank())return range(section-1);
        return ClassRules.resolve(section,custom,raw);
    }
    List<String> due(LocalDateTime now){
        List<String> result=new ArrayList<>();
        alertsFor(now,now.toLocalDate(),result);
        if(now.getHour()>=22)alertsFor(now,now.toLocalDate().plusDays(1),result);
        return result;
    }
    private void alertsFor(LocalDateTime now,LocalDate date,List<String> result){
        int w=(int)java.time.temporal.ChronoUnit.WEEKS.between(db.start,date)+1;
        if(date.isBefore(db.start)||w>53)return;
        int lead=db.count("lead")==0?20:db.count("lead");
        int day=date.getDayOfWeek().getValue();
        for(List<Course> courses:List.of(db.remote,db.local)){
            for(Course c:courses){
                if(c.dayOfWeek!=day||c.startSection<1||!ScheduleParser.weekIncluded(c.weeks,w))continue;
                int minutes=ClassRules.minutes(range(c.startSection));
                if(minutes<0)continue;
                LocalDateTime time=date.atStartOfDay().plusMinutes(minutes);
                long seconds=Duration.between(now,time).getSeconds();
                if(seconds<=0||seconds>7200)continue;
                String key=time+c.name+c.room;
                String info=(date.equals(now.toLocalDate())?"":"明天 ")+ClassRules.format(minutes)+"  "+c.name+"  "+c.room;
                if(db.on("remind")&&seconds<=lead*60&&sent.add(key))result.add(info);
                if(seconds<=3600&&db.get("rain").equals("true")){
                    int chance=0;
                    for(var h=time.withMinute(0);h.isBefore(time.plusMinutes(90));h=h.plusHours(1))
                        chance=Math.max(chance,forecast.getOrDefault(h,0));
                    if(chance>=50&&sent.add("rain"+key))result.add(info+" · 降雨概率 "+chance+"%，记得带伞");
                }
            }
        }
    }
    void tick(){
        LocalDateTime now=LocalDateTime.now();
        if(!today.equals(now.toLocalDate())){
            if(app.week!=0)app.week=db.preferred();
            today=now.toLocalDate();
            sent.removeIf(k->!k.startsWith(today.toString())&&!k.startsWith("rain"+today));
            app.draw();
        }
        if(db.get("rain").equals("true"))weather();
        var alerts=due(now);
        if(!alerts.isEmpty()){
            String msg=String.join("\n",alerts);
            if(tray!=null)tray.displayMessage("课表通",msg,TrayIcon.MessageType.INFO);else app.message(msg);
        }
    }
    void start(){
        if(SystemTray.isSupported())try{
            PopupMenu menu=new PopupMenu();
            MenuItem show=new MenuItem("打开课表通"),exit=new MenuItem("退出");
            ActionListener restore=e->{app.setVisible(true);app.setState(Frame.NORMAL);app.toFront();};
            show.addActionListener(restore);exit.addActionListener(e->System.exit(0));menu.add(show);menu.add(exit);
            tray=new TrayIcon(app.getIconImage(),"课表通",menu);tray.setImageAutoSize(true);tray.addActionListener(restore);
            SystemTray.getSystemTray().add(tray);
        }catch(AWTException e){tray=null;}
        new javax.swing.Timer(20000,e->tick()).start();tick();
        if(db.on("updates"))updates(false);
        app.autoRefresh();
        app.addWindowListener(new WindowAdapter(){
            boolean away;
            public void windowDeactivated(WindowEvent e){
                if(e.getOppositeWindow()==null&&!app.busy)away=true;
            }
            public void windowIconified(WindowEvent e){away=true;}
            public void windowActivated(WindowEvent e){
                if(away){away=false;app.autoRefresh();}
                if((app.system()&&app.dark!=night())||!app.accent.equals(accent(app.dark,app.tone(0x006d69,0x76e3cf)))){
                    app.theme();app.draw();
                }
            }
        });
    }
}
