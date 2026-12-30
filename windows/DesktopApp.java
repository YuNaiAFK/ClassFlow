package com.hltz.classreminder;

import com.formdev.flatlaf.*;
import javax.swing.*;
import javax.swing.border.*;
import javax.swing.table.*;
import java.awt.*;
import java.awt.event.*;
import java.io.*;
import java.nio.file.*;
import java.time.*;
import java.time.format.*;
import java.util.*;
import java.util.List;

public class DesktopApp extends JFrame {
    static final String[] DAYS={"周一","周二","周三","周四","周五","周六","周日"};
    static final String[] SCHOOLS={"华立教务","韩山师范学院","广州东华职业学院","东北石油大学 · WebVPN"};
    static final String[] NAV={"我的课表","成绩查询","偏好设置"};
    static final DateTimeFormatter DATE=DateTimeFormatter.ofPattern("MM.dd");
    static final Font FONT=new Font("Microsoft YaHei UI",0,14);
    final Planner db;
    boolean dark,busy;
    JTextField monday;
    JSpinner size;
    int tab,week,filter;
    Color bg,paper,ink,muted,accent,tint,line;
    String status="";
    DesktopApp(Planner model){
        super("课表通  ·  ClassFlow");
        db=model;week=db.current();
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setIconImage(new ImageIcon(getClass().getResource("/icon.png")).getImage());
        setMinimumSize(new Dimension(920,620));
        Rectangle area=GraphicsEnvironment.getLocalGraphicsEnvironment().getMaximumWindowBounds();
        setSize(Math.min(1230,area.width),Math.min(810,area.height));
        setLocationRelativeTo(null);
        theme();draw();
    }
    Color tone(int light,int night){return new Color(dark?night:light);}
    void theme(){
        dark=db.get("theme").equals("dark");
        if(dark)FlatDarkLaf.setup();else FlatLightLaf.setup();
        UIManager.put("defaultFont",FONT);
        UIManager.put("Button.arc",15);UIManager.put("Component.arc",12);
        UIManager.put("Button.borderWidth",0);UIManager.put("Button.focusWidth",1);
        UIManager.put("TextComponent.arc",12);
        UIManager.put("Component.minimumHeight",34);
        bg=tone(0xf3f6f9,0x12181f);paper=tone(0xffffff,0x1d2630);
        ink=tone(0x182d39,0xf2f7fc);muted=tone(0x586d7c,0xb0c2d1);
        accent=tone(0x006d69,0x76e3cf);tint=tone(0xdaf3ee,0x184643);line=tone(0xe4ebef,0x35424e);
        Color field=tone(0xf6f9fb,0x273541);
        for(String key:List.of("TextField","PasswordField","FormattedTextField","TextArea","ComboBox","Spinner","List","Table","TableHeader")){
            UIManager.put(key+".background",new javax.swing.plaf.ColorUIResource(key.equals("Table")||key.equals("List")?paper:field));
            UIManager.put(key+".foreground",new javax.swing.plaf.ColorUIResource(ink));
            UIManager.put(key+".selectionBackground",new javax.swing.plaf.ColorUIResource(tint));
            UIManager.put(key+".selectionForeground",new javax.swing.plaf.ColorUIResource(ink));
        }
        UIManager.put("Panel.background",new javax.swing.plaf.ColorUIResource(paper));
        UIManager.put("OptionPane.background",new javax.swing.plaf.ColorUIResource(paper));
        UIManager.put("OptionPane.messageForeground",new javax.swing.plaf.ColorUIResource(ink));
        UIManager.put("Component.focusedBorderColor",accent);
        UIManager.put("Component.borderColor",tone(0xb7c6ce,0x506476));
        UIManager.put("ComboBox.buttonBackground",field);
        UIManager.put("Spinner.buttonBackground",field);
        UIManager.put("TitlePane.background",paper);
        UIManager.put("TitlePane.foreground",ink);
        SwingUtilities.updateComponentTreeUI(this);
    }
    static JPanel panel(LayoutManager layout){
        JPanel p=new JPanel(layout);p.setOpaque(false);return p;
    }
    static void pad(JComponent v,int y,int x){v.setBorder(new EmptyBorder(y,x,y,x));}
    JPanel card(Color color,int radius){
        return new JPanel(new BorderLayout()){
            {setOpaque(false);}
            protected void paintComponent(Graphics g){
                Graphics2D b=(Graphics2D)g.create();b.setRenderingHint(RenderingHints.KEY_ANTIALIASING,RenderingHints.VALUE_ANTIALIAS_ON);
                b.setColor(color);b.fillRoundRect(0,0,getWidth(),getHeight(),radius,radius);b.dispose();
            }
        };
    }
    static JPanel row(){return panel(new FlowLayout(FlowLayout.LEFT,7,0));}
    JLabel text(String t,int size,Color color){
        JLabel l=new JLabel(t);l.putClientProperty("html.disable",true);l.setForeground(color);
        l.setFont(FONT.deriveFont(size>=17?1:0,(float)size));return l;
    }
    JButton button(String t,boolean solid,Runnable action){
        JButton b=new JButton(t);b.putClientProperty("html.disable",true);
        b.setBackground(solid?accent:paper);b.setForeground(solid?(dark?bg:Color.WHITE):ink);
        b.setMargin(new Insets(8,15,8,15));b.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
        b.addActionListener(e->action.run());return b;
    }
    void message(String msg){JOptionPane.showMessageDialog(this,msg,"课表通",JOptionPane.PLAIN_MESSAGE);}
    void save(){
        try{db.save();}catch(IOException e){message("无法保存本地数据，请检查文件夹权限和剩余空间。");}
    }
    void navigate(int next){
        if(next!=2){monday=null;size=null;}
        tab=next;draw();
    }
    void changeMode(boolean night){
        if(dark==night)return;
        db.put("theme",night?"dark":"light");
        save();
        theme();
        draw();
    }
    void draw(){
        JPanel root=new JPanel(new BorderLayout());root.setBackground(bg);
        JPanel side=new JPanel(new BorderLayout());side.setBackground(paper);side.setPreferredSize(new Dimension(187,1));pad(side,25,15);
        JPanel top=panel(new BorderLayout(10,0));pad(top,0,8);
        top.add(new JLabel(new ImageIcon(getIconImage().getScaledInstance(38,38,Image.SCALE_SMOOTH))),"West");
        top.add(text("课表通",22,ink));side.add(top,"North");
        JPanel pages=panel(new GridLayout(3,1,0,9));
        for(int i=0;i<3;i++){
            int index=i;
            JButton b=button(NAV[i],false,()->navigate(index));b.setHorizontalAlignment(2);
            b.setIcon(new LineIcon(i,i==tab?accent:muted));b.setIconTextGap(14);b.setMargin(new Insets(13,20,13,12));
            b.setBackground(i==tab?tint:paper);b.setForeground(i==tab?accent:muted);
            pages.add(b);
        }
        JPanel nav=panel(new BorderLayout());nav.setBorder(new EmptyBorder(40,0,0,0));nav.add(pages,"North");side.add(nav);
        JPanel user=panel(new GridLayout(0,1,0,7));pad(user,0,8);
        user.add(text(db.get("owner").isEmpty()?"本地课表":SCHOOLS[db.count("school")],14,ink));
        user.add(text(db.get("synced").isEmpty()?"未同步教务数据":"同步于 "+db.get("synced"),12,muted));
        side.add(user,"South");root.add(side,"West");
        JPanel main=panel(new BorderLayout(0,19));pad(main,24,25);root.add(main);
        JPanel head=panel(new BorderLayout());head.add(text(NAV[tab],25,ink));
        JPanel actions=row();
        if(tab==0)actions.add(button("＋  添加课程",false,()->editor(null,1,1)));
        if(tab<2){
            JButton sync=button(busy?"正在连接…":tab==0?"同步课表":"查询成绩",true,()->sync(tab==1));
            sync.setEnabled(!busy);actions.add(sync);
        }
        head.add(actions,"East");main.add(head,"North");
        main.add(tab==0?schedule():tab==1?grades():settings());
        if(!status.isBlank()){
            JPanel foot=panel(new BorderLayout());
            foot.add(text(status,13,accent));
            if(status.contains("失败") && tab!=2)foot.add(button("问题反馈",false,this::feedback),"East");
            main.add(foot,"South");
        }
        setContentPane(root);revalidate();repaint();
    }
    void changeWeek(int target){week=Math.clamp(target,1,53);draw();}
    JPanel schedule(){
        JPanel page=panel(new BorderLayout(0,15));
        LocalDate mon=db.start.plusWeeks(week-1);
        JPanel tools=panel(new BorderLayout());JPanel left=row();
        left.add(button("‹",false,()->changeWeek(week-1)));
        String[] names=new String[53];for(int i=0;i<53;i++)names[i]="第 "+(i+1)+" 周";
        JComboBox<String> weeks=new JComboBox<>(names);weeks.setSelectedIndex(week-1);
        weeks.addActionListener(e->changeWeek(weeks.getSelectedIndex()+1));left.add(weeks);
        left.add(button("›",false,()->changeWeek(week+1)));left.add(button("本周",false,()->changeWeek(db.current())));
        tools.add(left,"West");
        tools.add(text((db.get("term").isEmpty()?"":db.get("term")+"   ·   ")+mon.getYear()+" 年   "+DATE.format(mon)+" — "+DATE.format(mon.plusDays(6)),14,muted),"East");
        page.add(tools,"North");
        JPanel grid=card(paper,24);grid.setLayout(new GridLayout(0,8,5,5));pad(grid,9,9);
        JLabel mark=text("节次",13,muted);mark.setHorizontalAlignment(0);grid.add(mark);
        for(int d=0;d<7;d++){
            LocalDate date=mon.plusDays(d);boolean today=date.equals(LocalDate.now());
            JPanel h=card(today?tint:paper,14);h.setLayout(new GridLayout(2,1));pad(h,5,0);
            JLabel day=text(DAYS[d],15,today?accent:ink),num=text(DATE.format(date),12,today?accent:muted);
            day.setHorizontalAlignment(0);num.setHorizontalAlignment(0);h.add(day);h.add(num);grid.add(h);
        }
        int end=12;
        for(Course c:db.remote)end=Math.max(end,Math.min(30,c.endSection));
        for(Course c:db.local)end=Math.max(end,c.endSection);
        int font=db.get("size").isEmpty()?14:db.count("size");
        for(int n=1;n<=end;n+=2){
            JLabel sec=text(n+" – "+(n+1)+" 节",14,muted);sec.setHorizontalAlignment(0);grid.add(sec);
            for(int d=1;d<=7;d++){
                int day=d,slot=n;
                List<Course> items=db.at(week,d,n);
                JPanel cell;
                if(items.isEmpty()){
                    cell=card(tone(0xf6f8fa,0x242f39),13);
                    JLabel plus=text("",20,accent);plus.setHorizontalAlignment(0);cell.add(plus);
                    cell.addMouseListener(new MouseAdapter(){
                        public void mouseEntered(MouseEvent e){plus.setText("+");}
                        public void mouseExited(MouseEvent e){plus.setText("");}
                        public void mouseClicked(MouseEvent e){editor(null,day,slot);}
                    });
                    cell.setToolTipText("点击添加课程");
                }else{
                    Course c=items.getFirst();int id=Math.floorMod(c.name.hashCode(),5);
                    Color fill=tone(new int[]{0xdaf3ee,0xe4ebff,0xffecd5,0xf3e5fc,0xffe4e7}[id],new int[]{0x184643,0x273960,0x51391f,0x463359,0x542e3a}[id]);
                    cell=card(fill,15);pad(cell,4,8);
                    JTextArea label=new JTextArea(c.name);label.setOpaque(false);label.setLineWrap(true);label.setEditable(false);
                    label.setFocusable(false);label.setForeground(ink);label.setFont(FONT.deriveFont(1,(float)font));label.setBorder(null);
                    cell.add(label);JLabel room=text((items.size()>1?"+"+(items.size()-1)+"  ":"")+c.room,12,ink);cell.add(room,"South");
                    MouseAdapter click=new MouseAdapter(){public void mouseClicked(MouseEvent e){details(items);}};
                    for(JComponent v:new JComponent[]{cell,label,room}){v.addMouseListener(click);v.setToolTipText(c.name+"  "+c.room+"  "+c.teacher);v.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));}
                }
                cell.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));grid.add(cell);
            }
        }
        grid.setPreferredSize(new Dimension(700,(1+(end+1)/2)*(font*3+28)+20));
        JScrollPane scroll=new JScrollPane(grid);scroll.setBorder(null);scroll.getViewport().setBackground(bg);scroll.getVerticalScrollBar().setUnitIncrement(26);page.add(scroll);
        if(db.local.isEmpty()&&db.remote.isEmpty()){
            JPanel welcome=card(tint,15);pad(welcome,9,16);
            welcome.add(text("点击空白格开始排课，或从教务系统同步整学期课表。",14,accent));
            welcome.add(button("设置开学日期",false,()->navigate(2)),"East");page.add(welcome,"South");
        }
        return page;
    }
    record LineIcon(int index,Color color) implements Icon{
        public int getIconWidth(){return 20;}public int getIconHeight(){return 20;}
        public void paintIcon(Component c,Graphics g,int x,int y){
            Graphics2D b=(Graphics2D)g.create();b.translate(x,y);b.setColor(color);
            b.setRenderingHint(RenderingHints.KEY_ANTIALIASING,RenderingHints.VALUE_ANTIALIAS_ON);b.setStroke(new BasicStroke(1.7f,1,1));
            if(index==0){b.drawRoundRect(2,4,16,14,4,4);b.drawLine(2,9,18,9);b.drawLine(6,2,6,6);b.drawLine(14,2,14,6);}
            if(index==1){b.drawLine(2,18,18,18);for(int i=0;i<3;i++)b.drawLine(5+i*5,14,5+i*5,10-i*4);}
            if(index==2)for(int i=0;i<3;i++){int h=4+i*6,w=i==1?13:6;b.drawLine(1,h,19,h);b.fillOval(w-2,h-2,5,5);}
            b.dispose();
        }
    }
    void details(List<Course> items){
        Course c=items.size()==1?items.getFirst():(Course)JOptionPane.showInputDialog(this,"选择要查看的课程","同一时段",JOptionPane.PLAIN_MESSAGE,null,items.toArray(),items.getFirst());
        if(c==null)return;
        if(db.local.contains(c)){editor(c,c.dayOfWeek,c.startSection);return;}
        JTextArea info=new JTextArea(String.join("\n",c.name,DAYS[c.dayOfWeek-1]+"   "+c.startSection+"–"+c.endSection+" 节",c.weeks,c.room,c.teacher));
        info.setEditable(false);info.setOpaque(false);JOptionPane.showMessageDialog(this,info,"课程详情",JOptionPane.PLAIN_MESSAGE);
    }
    JPanel form(Object... parts){
        JPanel p=panel(new GridLayout(0,2,12,9));pad(p,10,4);
        for(Object part:parts)p.add(part instanceof String s?text(s,14,ink):(JComponent)part);
        return p;
    }
    void editor(Course old,int d,int n){
        JTextField name=new JTextField(old==null?"":old.name,15),room=new JTextField(old==null?"":old.room),teacher=new JTextField(old==null?"":old.teacher);
        JTextField spans=new JTextField(old==null?""+week:old.weeks);
        JComboBox<String> day=new JComboBox<>(DAYS);day.setSelectedIndex(d-1);
        JSpinner first=new JSpinner(new SpinnerNumberModel(n,1,30,1)),last=new JSpinner(new SpinnerNumberModel(old==null?n+1:old.endSection,1,30,1));
        JPanel p=form("课程名称",name,"上课地点",room,"授课老师",teacher,"星期",day,"开始节次",first,"结束节次",last,"周次（如 1-8,10,12）",spans);
        String[] opts=old==null?new String[]{"保存","取消"}:new String[]{"保存","取消","删除课程"};
        while(true){
            int r=JOptionPane.showOptionDialog(this,p,old==null?"添加课程":"编辑课程",-1,-1,null,opts,opts[0]);
            if(r==2 && JOptionPane.showConfirmDialog(this,"删除这门课的所有排课？","删除课程",0)==0){db.local.remove(old);save();draw();return;}
            if(r!=0)return;
            Course c=new Course();c.name=name.getText().strip();c.teacher=teacher.getText().strip();c.room=room.getText().strip();c.dayOfWeek=day.getSelectedIndex()+1;
            c.startSection=(int)first.getValue();c.endSection=(int)last.getValue();
            if(c.name.isBlank()||c.endSection<c.startSection){message("请填写课程名称，并检查起止节次。");continue;}
            try{c.weeks=Planner.weeks(spans.getText());}catch(IllegalArgumentException e){message("周次范围是 1 至 53，多个周次请用逗号分隔。");continue;}
            if(old!=null)db.local.remove(old);
            db.local.add(c);save();draw();return;
        }
    }
    JPanel grades(){
        JPanel p=panel(new BorderLayout(0,16));
        ScoreTerms terms=new ScoreTerms(db.scores);
        JComboBox<String> term=new JComboBox<>(terms.options.toArray(String[]::new));
        term.setSelectedIndex(filter);term.addActionListener(e->{filter=term.getSelectedIndex();draw();});
        List<Score> rows=terms.select(filter);ScoreStats stats=new ScoreStats(rows);
        JPanel header=panel(new BorderLayout());header.add(term,"West");
        header.add(text("平均绩点   "+stats.average+"      总学分   "+stats.credits+"      课程   "+rows.size(),16,accent),"East");p.add(header,"North");
        JPanel body=card(paper,22);pad(body,14,16);p.add(body);
        if(rows.isEmpty()){
            JLabel empty=text("暂无成绩，点击右上角「查询成绩」连接学校教务系统。",15,muted);
            empty.setHorizontalAlignment(0);body.add(empty);return p;
        }
        DefaultTableModel model=new DefaultTableModel(new String[]{"课程名称","成绩","学分","绩点","课程性质","学期"},0){
            public boolean isCellEditable(int r,int c){return false;}
        };
        for(Score s:rows)model.addRow(new Object[]{s.name,s.score,s.credit,s.gpa,s.nature,s.term});
        JTable t=new JTable(model);t.setRowHeight(45);t.setShowHorizontalLines(true);t.setGridColor(line);t.setAutoCreateRowSorter(true);
        DefaultTableCellRenderer renderer=new DefaultTableCellRenderer();renderer.putClientProperty("html.disable",true);
        t.setDefaultRenderer(Object.class,renderer);t.getColumnModel().getColumn(0).setPreferredWidth(245);
        t.getColumnModel().getColumn(5).setPreferredWidth(135);
        JScrollPane scroll=new JScrollPane(t);scroll.getViewport().setBackground(paper);scroll.setBorder(null);body.add(scroll);
        p.add(text("上次查询  "+db.get("scoreDate")+"    ·    平均绩点按学分加权计算",13,muted),"South");
        return p;
    }
    void feedback(){
        String link=Feedback.link("Windows 1.0.5");
        String[] choices={"前往 GitHub","复制链接","取消"};
        int answer=JOptionPane.showOptionDialog(this,Feedback.NOTICE,"问题反馈",-1,-1,null,choices,choices[0]);
        if(answer==0){
            try{Desktop.getDesktop().browse(java.net.URI.create(link));return;}
            catch(IOException | UnsupportedOperationException | SecurityException ex){message("无法启动浏览器，请复制反馈链接。");}
        }
        if(answer==0||answer==1){
            try{
                Toolkit.getDefaultToolkit().getSystemClipboard().setContents(new java.awt.datatransfer.StringSelection(link),null);
                message("已复制反馈链接，请在浏览器中打开。");
            }catch(IllegalStateException ex){message("剪贴板正在使用，请稍后重试。");}
        }
    }
    JPanel settings(){
        JPanel page=panel(new BorderLayout());JPanel body=card(paper,20);pad(body,20,24);page.add(body,"North");
        JPanel modes=panel(new GridLayout(1,2,8,0));
        modes.add(button("浅色",!dark,()->changeMode(false)));
        modes.add(button("深色",dark,()->changeMode(true)));
        if(monday==null)monday=new JTextField(db.start.toString());
        else SwingUtilities.updateComponentTreeUI(monday);
        if(size==null)size=new JSpinner(new SpinnerNumberModel(db.get("size").isEmpty()?14:db.count("size"),12,22,1));
        else SwingUtilities.updateComponentTreeUI(size);
        JPanel fields=form("外观（即时生效）",modes,"课表字号",size,"第一周的星期一（年-月-日）",monday,"本机数据",button("打开数据文件夹",false,()->{
            try{Files.createDirectories(db.file.getParent());Desktop.getDesktop().open(db.file.getParent().toFile());}
            catch(IOException ex){message("无法打开数据文件夹");}
        }));
        body.add(fields);
        JPanel buttons=row();
        buttons.add(button("保存设置",true,()->{
            if(busy){message("同步完成后再保存设置。");return;}
            try{
                LocalDate day=LocalDate.parse(monday.getText().trim());if(day.getDayOfWeek()!=DayOfWeek.MONDAY)throw new IllegalArgumentException();
                db.start=day;
            }catch(Exception e){message("请选择星期一，例如 2026-09-07。");return;}
            db.put("size",size.getValue());save();week=db.current();status="设置已保存";draw();
        }));
        JButton clear=button("清除教务数据",false,()->{
            if(JOptionPane.showConfirmDialog(this,"清除已同步的课表、成绩和账号？手动添加的课程会保留。","清除教务数据",0)==0){
                db.clear();filter=0;save();status="已清除教务数据";draw();
            }
        });clear.setEnabled(!busy);buttons.add(clear);body.add(buttons,"South");
        JPanel report=card(tint,16);pad(report,12,18);
        report.add(text(Feedback.HINT,14,accent));
        report.add(button("问题反馈",true,this::feedback),"East");
        JPanel middle=panel(new BorderLayout());middle.add(report,"North");page.add(middle);
        JPanel notes=panel(new GridLayout(0,1,5,8));pad(notes,20,0);
        notes.add(text("课表通   /   Windows  1.0.5",16,ink));
        notes.add(text("账号与学习数据保存在当前 Windows 用户目录。密码不写入磁盘。",14,muted));
        notes.add(text("修改开学日期会调整本地课程对应的日历日期。",14,muted));
        page.add(notes,"South");return page;
    }
    JPanel schoolForm(JComboBox<String> school,JTextField user,JPasswordField password){
        JPanel login=panel(new BorderLayout(0,10));
        login.add(form("学校",school),"North");
        JPanel fields=form("教务账号",user,"密码",password);
        CardLayout cards=new CardLayout();JPanel center=panel(cards);
        center.add(fields,"account");
        JPanel web=card(tint,14);pad(web,10,12);
        web.add(text("webvpn.nepu.edu.cn",15,accent),"North");
        web.add(text("在浏览器中完成校方认证。如有扫码选项，请本人扫码。",13,ink));
        center.add(web,"web");login.add(center);
        JLabel hint=text("",13,muted);login.add(hint,"South");
        Runnable update=()->{
            int index=school.getSelectedIndex();
            cards.show(center,index==CampusClient.NEPU?"web":"account");
            hint.setText(switch(index){
                case 0->"仅通过学校 HTTPS 站点登录，密码不会保存。";
                case 1->"韩师登录尚待校内验证，暂不支持微信或验证码。";
                case CampusClient.NEPU->"点击确定打开 WebVPN。暂不支持自动同步课表和成绩。";
                default->"请连接东华校园网。若无 HTTPS 登录页，无法同步。";
            });
        };
        update.run();school.addActionListener(e->{password.setText("");user.setText("");update.run();});
        return login;
    }
    void sync(boolean grades){
        if(busy)return;
        JComboBox<String> school=new JComboBox<>(SCHOOLS);school.setSelectedIndex(db.count("school"));
        JTextField user=new JTextField(db.get("owner"),16);JPasswordField password=new JPasswordField(16);
        JPanel login=schoolForm(school,user,password);
        String title=grades?"查询成绩":"同步整学期课表";
        if(JOptionPane.showConfirmDialog(this,login,title,2,-1)!=0)return;
        if(school.getSelectedIndex()==CampusClient.NEPU){
            try{Desktop.getDesktop().browse(java.net.URI.create(CampusClient.WEBVPN));}
            catch(IOException | UnsupportedOperationException | SecurityException e){message("请在浏览器打开 "+CampusClient.WEBVPN);}
            return;
        }
        String id=user.getText().trim();int index=school.getSelectedIndex();
        char[] secret=password.getPassword();password.setText("");
        if(id.isEmpty()||secret.length==0){Arrays.fill(secret,'\0');message("请输入账号和密码。");return;}
        boolean different=!db.get("owner").isEmpty() && (db.count("school")!=index || !db.get("owner").equals(id));
        if(different&&JOptionPane.showConfirmDialog(this,"切换账号成功后，旧账号的课表和成绩将被清除。继续？","更换账号",0)!=0){Arrays.fill(secret,'\0');return;}
        busy=true;status="正在连接"+SCHOOLS[index]+"…";draw();
        new SwingWorker<Void,Void>(){
            List<Course> courses;List<Score> scores;String term;LocalDate start;
            protected Void doInBackground()throws Exception{
                CampusClient client=new CampusClient(index,Base64.getEncoder()::encodeToString);
                try{client.login(id,new String(secret));}finally{Arrays.fill(secret,'\0');}
                if(grades){
                    scores=ScoreParser.parse(client.fetchScores(""));
                    if(scores.stream().noneMatch(s->!s.name.isBlank()&&!s.score.isBlank()))throw new IOException("未识别到有效成绩");
                }else{
                    String html=client.fetchMainNew();term=ScheduleParser.extractXnxq(html);
                    String mode=ScheduleParser.extractSjms(html);
                    if(term.isBlank()||mode.isBlank())throw new IOException("未识别到学期信息");
                    start=LocalDate.parse(ScheduleParser.extractWeeks(html).getFirst().date).with(DayOfWeek.MONDAY);
                    courses=ScheduleParser.parseKbHtml(client.fetchKbHtml(mode,term,"all")).courses;
                    if(courses.isEmpty())throw new IOException("未识别到整学期课表");
                }
                return null;
            }
            protected void done(){
                busy=false;
                try{
                    get();
                    if(different){db.clear();filter=0;}
                    db.put("school",index);db.put("owner",id);
                    String now=LocalDateTime.now().format(DateTimeFormatter.ofPattern("MM-dd HH:mm"));
                    if(grades){db.scores=new ArrayList<>(scores);filter=0;db.put("scoreDate",now);}
                    else{db.remote=new ArrayList<>(courses);db.start=start;db.put("term",term);db.put("synced",now);week=db.current();}
                    status=title+"成功";save();
                }catch(Exception ex){
                    Throwable cause=ex.getCause();
                    String reason=cause instanceof IOException&&cause.getMessage()!=null&&cause.getMessage().matches("^[\\u4e00-\\u9fa5].{0,60}$")?cause.getMessage():"请检查网络和学校登录方式";
                    status=title+"失败："+reason+"。已保留本地数据。";
                }
                draw();
            }
        }.execute();
    }
    public static void main(String[] args){
        SwingUtilities.invokeLater(()->{
            try{
                Path dir=Path.of(System.getenv("LOCALAPPDATA"),"ClassFlow");
                new DesktopApp(new Planner(dir.resolve("planner.properties"))).setVisible(true);
            }catch(Exception e){JOptionPane.showMessageDialog(null,"课表通启动失败："+e.getMessage());System.exit(1);}
        });
    }
}
