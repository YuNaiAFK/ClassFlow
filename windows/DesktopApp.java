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
    static final String[] SCHOOLS={"华立教务","韩山师范学院","广州东华职业学院","东北石油大学 · WebVPN","合肥职业技术学院 · WebVPN","自定义教务网址"};
    static final String[] NAV={"我的课表","成绩查询","偏好设置"};
    static final DateTimeFormatter DATE=DateTimeFormatter.ofPattern("MM.dd");
    static final Font FONT=new Font("Microsoft YaHei UI",0,14);
    final Planner db;
    boolean dark,busy;
    final Services services;
    final javax.swing.Timer spin=new javax.swing.Timer(55,e->repaint());
    boolean system(){return !List.of("dark","light").contains(db.get("theme"));}
    JCheckBox remember;
    JTextField monday;
    JSpinner size;
    int tab,week,filter;
    Color bg,paper,ink,muted,accent,tint,line;
    String status="";
    DesktopApp(Planner model){
        super("课表通  ·  ClassFlow");
        db=model;services=new Services(this);week=db.preferred();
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
        dark=system()?Services.night():db.get("theme").equals("dark");
        if(dark)FlatDarkLaf.setup();else FlatLightLaf.setup();
        UIManager.put("defaultFont",FONT);
        UIManager.put("Button.arc",15);UIManager.put("Component.arc",12);
        UIManager.put("Button.borderWidth",0);UIManager.put("Button.focusWidth",1);
        UIManager.put("TextComponent.arc",12);
        UIManager.put("Component.minimumHeight",34);
        bg=tone(0xf3f6f9,0x12181f);paper=tone(0xffffff,0x1d2630);
        ink=tone(0x182d39,0xf2f7fc);muted=tone(0x586d7c,0xb0c2d1);
        accent=tone(0x006d69,0x76e3cf);tint=tone(0xdaf3ee,0x184643);line=tone(0xe4ebef,0x35424e);
        accent=Services.accent(dark,accent);tint=Services.mix(paper,accent,dark?.18:.12);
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
    boolean save(){
        try{db.save();return true;}catch(IOException e){
            db.rollback();monday=null;size=null;
            status="本地保存失败，请检查文件夹权限和剩余空间。";message(status);return false;
        }
    }
    long changed;
    final javax.swing.Timer transition=new javax.swing.Timer(16,e->{
        if(System.nanoTime()-changed>=150000000)((javax.swing.Timer)e.getSource()).stop();
        repaint();
    });
    void navigate(int next){
        if(isShowing()&&next!=tab){changed=System.nanoTime();transition.restart();}
        if(next!=2){monday=null;size=null;}
        tab=next;draw();
    }
    void changeMode(String mode){
        db.put("theme",mode);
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
        JPanel main=new JPanel(new BorderLayout(0,19)){
            public void paint(Graphics graphics){
                if(!transition.isRunning()){super.paint(graphics);return;}
                float t=Math.clamp((System.nanoTime()-changed)/150000000f,0f,1f);
                Graphics2D g=(Graphics2D)graphics.create();
                g.setComposite(AlphaComposite.SrcOver.derive(.62f+.38f*t));
                g.translate(0,Math.round(5*(1-t)*(1-t)));super.paint(g);g.dispose();
            }
        };main.setOpaque(false);pad(main,24,25);root.add(main);
        JPanel head=panel(new BorderLayout());head.add(text(NAV[tab],25,ink));
        JPanel actions=row();
        if(tab==0)actions.add(button("＋  添加课程",false,()->editor(null,1,1)));
        if(tab==0&&!db.get("date1").isEmpty()){
            JButton refresh=button(week==0?"刷新本周":"刷新第 "+week+" 周",false,()->sync(false,true,false));
            refresh.setEnabled(!busy);actions.add(refresh);
        }
        if(tab==1&&!db.scores.isEmpty())actions.add(button("导出 CSV",false,()->services.export(new ScoreTerms(db.scores).select(filter))));
        if(tab<2){
            JButton sync=button(busy?"正在连接…":tab==0?"同步课表":"查询成绩",true,()->sync(tab==1));
            if(busy)sync.setIcon(new Icon(){
                public int getIconWidth(){return 18;}
                public int getIconHeight(){return 18;}
                public void paintIcon(Component c,Graphics g,int x,int y){
                    Graphics2D b=(Graphics2D)g.create();b.setColor(ink);b.setStroke(new BasicStroke(2));
                    b.drawArc(x+2,y+2,14,14,(int)(-System.currentTimeMillis()/3%360),270);b.dispose();
                }
            });
            sync.setDisabledIcon(sync.getIcon());sync.setEnabled(!busy);actions.add(sync);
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
    void changeWeek(int target){week=Math.clamp(target,0,53);draw();}
    JPanel schedule(){
        JPanel page=panel(new BorderLayout(0,15));
        LocalDate mon=db.start.plusWeeks((week==0?db.current():week)-1);
        JPanel tools=panel(new BorderLayout());JPanel left=row();
        left.add(button("‹",false,()->changeWeek(week-1)));
        String[] names=new String[54];names[0]="全部周次";for(int i=0;i<53;i++)names[i+1]="第 "+(i+1)+" 周";
        JComboBox<String> weeks=new JComboBox<>(names);weeks.setSelectedIndex(week);
        weeks.addActionListener(e->changeWeek(weeks.getSelectedIndex()));left.add(weeks);
        left.add(button("›",false,()->changeWeek(week+1)));left.add(button("本周",false,()->changeWeek(db.current())));
        tools.add(left,"West");
        tools.add(text((db.get("term").isEmpty()?"":db.get("term")+"   ·   ")+(week==0?"":mon.getYear()+" 年   "+DATE.format(mon)+" — "+DATE.format(mon.plusDays(6))),14,muted),"East");
        JPanel options=panel(new BorderLayout(0,10));options.add(tools,"North");
        JPanel days=panel(new GridLayout(1,7,6,0));int mask=db.days();
        for(int i=0;i<7;i++){
            int bit=1<<i;
            JButton b=button(DAYS[i],false,()->{
                if(mask==bit){message("请至少保留一天。");return;}
                db.put("days",mask^bit);save();draw();
            });
            b.setMargin(new Insets(3,6,3,6));
            if((mask&bit)!=0){b.setBackground(tint);b.setForeground(accent);}
            b.setToolTipText("显示或隐藏"+DAYS[i]);days.add(b);
        }
        options.add(days);
        if(db.get("rain").equals("true"))options.add(text(services.outlook(),13,muted),"South");page.add(options,"North");
        JPanel grid=card(paper,24);grid.setLayout(new GridLayout(0,Integer.bitCount(mask)+1,5,5));pad(grid,9,9);
        JLabel mark=text("节次",13,muted);mark.setHorizontalAlignment(0);grid.add(mark);
        for(int d=0;d<7;d++){
            if((mask&(1<<d))==0)continue;
            LocalDate date=mon.plusDays(d);boolean today=week!=0&&date.equals(LocalDate.now());
            JPanel h=card(today?tint:paper,14);h.setLayout(new GridLayout(2,1));pad(h,5,0);
            JLabel day=text(DAYS[d],15,today?accent:ink),num=text(week==0?"":DATE.format(date),12,today?accent:muted);
            day.setHorizontalAlignment(0);num.setHorizontalAlignment(0);h.add(day);h.add(num);grid.add(h);
        }
        int end=12;
        for(Course c:db.remote)end=Math.max(end,Math.min(30,c.endSection));
        for(Course c:db.local)end=Math.max(end,c.endSection);
        int font=db.get("size").isEmpty()?14:db.count("size");
        for(int n=1;n<=end;n+=2){
            JLabel sec=text(n+" – "+(n+1)+" 节",14,muted);sec.setHorizontalAlignment(0);JPanel slotLabel=panel(new GridLayout(0,1));slotLabel.add(sec);
            String firstTime=services.range(n),secondTime=services.range(n+1);
            for(String time:new LinkedHashSet<>(List.of(firstTime,secondTime))){
                if(time.isBlank())continue;
                JLabel at=text(time,12,muted);at.setHorizontalAlignment(0);slotLabel.add(at);
            }
            grid.add(slotLabel);
            for(int d=1;d<=7;d++){
                if((mask&(1<<(d-1)))==0)continue;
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
        grid.addComponentListener(new ComponentAdapter(){
            public void componentResized(ComponentEvent event){
                int height=font*3+28;
                for(Component cell:grid.getComponents())if(cell instanceof JPanel box)
                    for(Component child:box.getComponents())if(child instanceof JTextArea label){
                        int width=Math.max(35,box.getWidth()-16);
                        int lines=Math.ceilDiv(label.getFontMetrics(label.getFont()).stringWidth(label.getText()),width);
                        height=Math.max(height,Math.min(5,lines)*label.getFontMetrics(label.getFont()).getHeight()+32);
                    }
                Dimension target=new Dimension(640,(grid.getComponentCount()/(Integer.bitCount(mask)+1))*height+20);
                if(!target.equals(grid.getPreferredSize())){grid.setPreferredSize(target);grid.revalidate();}
            }
        });
        grid.setPreferredSize(new Dimension(640,(1+(end+1)/2)*(font*3+28)+20));
        JScrollPane scroll=new JScrollPane(grid);scroll.setBorder(null);scroll.getViewport().setBackground(bg);scroll.getVerticalScrollBar().setUnitIncrement(26);page.add(scroll);
        if(!db.get("remark").isBlank()){
            JLabel remark=text("备注  ·  "+db.get("remark"),13,muted);
            remark.setToolTipText(db.get("remark"));page.add(remark,"South");
        }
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
        JTextField spans=new JTextField(old==null?""+(week==0?db.current():week):old.weeks);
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
        JTable t=new JTable(model);t.addMouseListener(new MouseAdapter(){
            public void mouseClicked(MouseEvent e){
                int n=t.rowAtPoint(e.getPoint());if(n<0||e.getClickCount()!=2)return;
                Score s=rows.get(t.convertRowIndexToModel(n));
                JTextArea detail=new JTextArea(s.name+"\n"+s.term+"  "+s.nature+"  "+s.examType+"\n成绩 "+s.score+"    学分 "+s.credit+"    绩点 "+s.gpa);
                detail.setEditable(false);JOptionPane.showMessageDialog(DesktopApp.this,detail,"成绩详情",-1);
            }
        });t.setRowHeight(45);t.setShowHorizontalLines(true);t.setGridColor(line);t.setAutoCreateRowSorter(true);
        DefaultTableCellRenderer renderer=new DefaultTableCellRenderer();renderer.putClientProperty("html.disable",true);
        t.setDefaultRenderer(Object.class,renderer);t.getColumnModel().getColumn(0).setPreferredWidth(245);
        t.getColumnModel().getColumn(5).setPreferredWidth(135);
        JScrollPane scroll=new JScrollPane(t);scroll.getViewport().setBackground(paper);scroll.setBorder(null);body.add(scroll);
        p.add(text("上次查询  "+db.get("scoreDate")+"    ·    平均绩点按学分加权计算    ·    双击查看详情",13,muted),"South");
        return p;
    }
    void feedback(){
        Feedback.Log[] logs=Feedback.history();
        if(logs.length>0){
            Object[] options=new Object[logs.length+1];options[0]="普通反馈";
            System.arraycopy(logs,0,options,1,logs.length);
            Object selected=JOptionPane.showInputDialog(this,"最近错误在前","问题反馈",-1,null,options,options[1]);
            if(selected==null)return;
            if(selected instanceof Feedback.Log log){report(log);return;}
        }
        report(null);
    }
    void report(Feedback.Log log){
        String version="Windows 1.1.16";
        String link=log==null?Feedback.link(version):log.link(version);
        String notice=log==null?Feedback.NOTICE:log.preview(version)+Feedback.HELP;
        String[] choices={"写邮件",log==null?"复制邮箱":"复制日志","取消"};
        int answer=JOptionPane.showOptionDialog(this,notice,log==null?"问题反馈":"操作失败 · 匿名日志",-1,-1,null,choices,choices[0]);
        if(answer==0){
            try{Desktop.getDesktop().mail(java.net.URI.create(link));return;}
            catch(IOException | UnsupportedOperationException | SecurityException ex){/* Fall back to copying the address. */}
        }
        if(answer==0||answer==1){
            try{
                Toolkit.getDefaultToolkit().getSystemClipboard().setContents(new java.awt.datatransfer.StringSelection(log!=null&&answer==1?log.preview(version):Feedback.EMAIL),null);
                message(log!=null&&answer==1?"已复制匿名日志":"已复制收件邮箱，请使用邮件应用发送反馈。");
            }catch(IllegalStateException ex){message("剪贴板正在使用，请稍后重试。");}
        }
    }
    JPanel bellFields(JTextField[] inputs){
        JPanel rows=panel(new GridLayout(0,3,12,6));
        for(String heading:List.of("起始节次","学校 / 默认","自定义时间"))rows.add(text(heading,14,accent));
        for(int n=1;n<=ClassRules.MAX;n++){
            rows.add(text("第 "+n+" 节",14,ink));
            String raw=db.get("slot"+n);
            String fallback=!raw.isEmpty()?raw:n%2==0?"同上一节":n>12?"未设置":ClassRules.resolve(n,"","");
            rows.add(text(fallback,14,muted));
            JTextField input=inputs[n]=new JTextField(db.get(services.bellKey(n)),13);
            input.getAccessibleContext().setAccessibleName("第 "+n+" 节自定义时间");
            rows.add(input);
        }
        return rows;
    }
    void bellEditor(){
        if(busy){message("请等待同步完成");return;}
        JTextField[] inputs=new JTextField[ClassRules.MAX+1];
        JScrollPane scroll=new JScrollPane(bellFields(inputs));
        scroll.setPreferredSize(new Dimension(520,Math.min(420,getHeight()/2)));
        scroll.getVerticalScrollBar().setUnitIncrement(28);
        Object[] content={"填写 08:30 或 08:30-10:00，留空恢复学校或默认时间。","第 13 节起未设置时间的课程不提醒。",scroll};
        while(true){
            int choice=JOptionPane.showOptionDialog(this,content,"作息时间",-1,-1,null,new String[]{"保存","恢复默认","取消"},"保存");
            if(choice==1){for(int n=1;n<inputs.length;n++)inputs[n].setText("");continue;}
            if(choice!=0)return;
            String[] values=new String[inputs.length];int n=1;
            try{for(;n<inputs.length;n++)values[n]=ClassRules.normalize(inputs[n].getText());}
            catch(IllegalArgumentException e){message("第 "+n+" 节："+e.getMessage());inputs[n].scrollRectToVisible(inputs[n].getBounds());continue;}
            String[] schoolTimes=new String[inputs.length];
            for(n=1;n<inputs.length;n++)schoolTimes[n]=db.get("slot"+n);
            int conflict=ClassRules.conflict(values,schoolTimes);
            if(conflict!=0){
                message("第 "+conflict+" 节："+ClassRules.CONFLICT);
                ((JComponent)inputs[conflict].getParent()).scrollRectToVisible(inputs[conflict].getBounds());continue;
            }
            for(n=1;n<inputs.length;n++){
                String key=services.bellKey(n);
                if(values[n].isEmpty())db.p.remove(key);else db.put(key,values[n]);
            }
            if(save()){services.sent.clear();status="作息时间已保存";}
            draw();return;
        }
    }
    JCheckBox toggle(String label,String key){
        JCheckBox b=new JCheckBox(label,key.equals("rain")?db.get(key).equals("true"):db.on(key));
        b.setOpaque(false);b.setForeground(ink);
        b.addActionListener(e->{db.put(key,b.isSelected());if(!save()){draw();return;}if(key.equals("weekend"))week=db.preferred();});
        return b;
    }
    JPanel settings(){
        JPanel page=panel(new BorderLayout());JPanel body=card(paper,20);pad(body,20,24);page.add(body,"North");
        JPanel modes=panel(new GridLayout(1,3,4,0));
        modes.add(button("跟随系统",system(),()->changeMode("system")));
        modes.add(button("浅色",!system()&&!dark,()->changeMode("light")));
        modes.add(button("深色",!system()&&dark,()->changeMode("dark")));
        if(monday==null)monday=new JTextField(db.start.toString());
        else SwingUtilities.updateComponentTreeUI(monday);
        if(size==null)size=new JSpinner(new SpinnerNumberModel(db.get("size").isEmpty()?14:db.count("size"),10,22,1));
        else SwingUtilities.updateComponentTreeUI(size);
        for(Component c:modes.getComponents())((JButton)c).setMargin(new Insets(5,2,5,2));
        JPanel font=panel(new BorderLayout());font.add(size);font.add(button("恢复默认",false,()->size.setValue(14)),"East");
        JSpinner lead=new JSpinner(new SpinnerNumberModel(db.count("lead")==0?20:db.count("lead"),1,120,1));
        lead.addChangeListener(e->{db.put("lead",lead.getValue());if(!save())draw();});
        JCheckBox rain=toggle("降雨提醒 · 提前 60 分钟","rain");
        JComboBox<String> places=new JComboBox<>(WeatherPlace.options(db.count("school")));
        places.setSelectedIndex(db.get("rainPlace").isEmpty()?0:services.place().ordinal()+1);
        places.addActionListener(e->{
            db.put("rainPlace",WeatherPlace.choice(places.getSelectedIndex()));if(!save()){draw();return;}
            services.resetForecast();
        });
        JPanel fields=form("外观（即时生效）",modes,"课表字号",font,
            toggle("周末自动显示下一周","weekend"),toggle("打开时自动刷新课表","refresh"),
            toggle("上课提醒 · 提前分钟数","remind"),lead,
            "课程时间 · 按起始节次提醒",button("设置作息时间",false,this::bellEditor),
            rain,places,
            "天气位置按城市估算，可手动选择",button("降雨数据源  ·  "+(db.get("weatherHost").isEmpty()?"Open-Meteo":"和风天气"),false,services::weatherSettings),
            toggle("启动时检查正式版更新","updates"),button("检查更新",false,()->services.updates(true)),
            db.get("owner").isEmpty()?"教务账号":"已登录 · "+SCHOOLS[db.count("school")],button("同步整学期课表",false,()->sync(false)),"第一周的星期一（年-月-日）",monday,"本机数据",button("打开数据文件夹",false,()->{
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
            db.put("size",size.getValue());if(!save()){draw();return;}week=db.preferred();status="设置已保存";draw();
        }));
        if(!db.get("siteHome").isEmpty())buttons.add(button("教务网址与 WebVPN",false,this::editGateway));
        JButton clear=button(db.get("owner").isEmpty()?"清除教务数据":"退出登录",false,()->{
            if(JOptionPane.showConfirmDialog(this,"清除已同步的课表、成绩和账号？手动添加的课程会保留。","清除教务数据",0)==0){
                int index=db.count("school");
                busy=true;status="正在清除教务数据…";draw();
                new SwingWorker<Void,Void>(){
                    protected Void doInBackground()throws Exception{
                        if(CampusClient.isWeb(index))DesktopWeb.logout(index);
                        return null;
                    }
                    protected void done(){
                        busy=false;
                        try{get();}catch(Exception e){status="无法清除网页会话，请重试退出登录。";draw();return;}
                        Planner before=db.snapshot();db.clear();
                        if(!save()){db.restore(before);draw();return;}
                        Feedback.clear();services.sent.clear();services.resetForecast();filter=0;status="已清除教务数据";draw();
                    }
                }.execute();
            }
        });clear.setEnabled(!busy);buttons.add(clear);
        if(!db.get("password").isEmpty())buttons.add(button("仅忘记密码",false,()->{
            if(!busy){db.p.remove("password");if(save())status="已忘记密码，保留本地课表和成绩";draw();}
        }));
        body.add(buttons,"South");
        JPanel report=card(tint,16);pad(report,12,18);
        report.add(text(Feedback.HINT,14,accent));
        report.add(button("问题反馈",true,this::feedback),"East");
        JPanel middle=panel(new BorderLayout());middle.add(report,"North");page.add(middle);
        JPanel notes=panel(new GridLayout(0,1,5,8));pad(notes,20,0);
        notes.add(text("课表通   /   Windows  1.1.16",16,ink));
        notes.add(text("勾选记住登录后，密码由当前 Windows 用户加密保存。退出登录可清除。",14,muted));
        notes.add(text("最小化后仍可提醒，关闭窗口即退出。所有学校均支持上课提醒和降雨提醒。",14,muted));
        page.add(notes,"South");
        JPanel wrap=panel(new BorderLayout());JScrollPane sc=new JScrollPane(page);
        sc.getViewport().setBackground(bg);sc.setBorder(null);sc.getVerticalScrollBar().setUnitIncrement(24);wrap.add(sc);
        return wrap;
    }
    private JTextField siteInput,vpnInput;
    JCheckBox manualVpn;
    private JPanel addresses(){
        JPanel box=panel(new GridLayout(0,1,0,6));pad(box,6,4);
        siteInput=new JTextField(db.get("siteHome"),28);
        siteInput.setEditable(db.get("siteHome").isEmpty());
        vpnInput=new JTextField(db.get("vpnHome"),28);
        manualVpn=new JCheckBox("手动指定 WebVPN 网址",!db.get("vpnHome").isEmpty());
        vpnInput.setEnabled(manualVpn.isSelected());
        manualVpn.addActionListener(e->{vpnInput.setEnabled(manualVpn.isSelected());if(manualVpn.isSelected())vpnInput.requestFocusInWindow();});
        box.add(text("教务系统网址",14,ink));box.add(siteInput);
        box.add(manualVpn);box.add(vpnInput);
        return box;
    }
    private String gateway(String home){
        if(!manualVpn.isSelected())return "";
        String entry=CampusClient.address(vpnInput.getText());
        if(entry.equals(home))throw new IllegalArgumentException();
        return entry;
    }
    private void editGateway(){
        if(busy)return;
        JPanel box=addresses();
        while(JOptionPane.showConfirmDialog(this,box,"教务网址与 WebVPN",2,-1)==0){
            try{
                String old=db.get("vpnHome");
                db.put("vpnHome",gateway(db.get("siteHome")));
                if(!save()){db.put("vpnHome",old);return;}
                sync(false,false,false,true);return;
            }catch(IllegalArgumentException invalid){message("请输入不同于教务网址的 WebVPN HTTPS 网址，不含参数。");}
        }
    }
    JPanel schoolForm(JComboBox<String> school,JTextField user,JPasswordField password){
        JPanel login=panel(new BorderLayout(0,10));
        login.add(form("学校",school),"North");
        JPanel fields=form("教务账号",user,"密码",password);
        CardLayout cards=new CardLayout();JPanel center=panel(cards);
        center.add(fields,"account");
        center.add(addresses(),"custom");
        JPanel web=card(tint,14);pad(web,10,12);
        JLabel domain=text("",15,accent);web.add(domain,"North");
        web.add(text("在内置网页完成校方认证，请使用同一学号。",13,ink));
        center.add(web,"web");login.add(center);
        JLabel hint=text("",13,muted);
        JPanel footer=panel(new BorderLayout(0,8));
        JButton campus=button("智慧韩园 · 统一身份认证",false,()->{});
        campus.addActionListener(event->{
            try{
                Process child=DesktopWeb.hanshan();
                campus.setEnabled(false);
                child.onExit().thenAccept(p->SwingUtilities.invokeLater(()->{
                    campus.setEnabled(true);
                    if(p.exitValue()!=0)report(Feedback.record(Feedback.Operation.WEB,DesktopWeb.failure(p.exitValue())));
                }));
            }catch(IOException ex){report(Feedback.record(Feedback.Operation.WEB,ex));}
        });
        remember=new JCheckBox("记住登录，允许自动刷新（仅限个人电脑）");footer.add(remember);footer.add(hint,"North");footer.add(campus,"South");login.add(footer,"South");
        Runnable update=()->{
            int index=school.getSelectedIndex();
            boolean portal=CampusClient.isWeb(index);
            domain.setText(portal&&index!=CampusClient.CUSTOM?java.net.URI.create(CampusClient.portal(index)).getAuthority():"");
            campus.setVisible(index==1);remember.setVisible(!portal);
            Window popup=SwingUtilities.getWindowAncestor(login);
            if(popup instanceof JDialog)popup.pack();
            cards.show(center,index==CampusClient.CUSTOM?"custom":portal?"web":"account");
            hint.setText(switch(index){
                case 0->"仅通过学校 HTTPS 站点登录。";
                case 1->"下方可扫码登录智慧韩园，仅供网页查看，不会自动同步。";
                case CampusClient.CUSTOM->"默认自动识别校内 WebVPN。请输入登录前的 HTTPS 网址，不含参数。";
                case CampusClient.NEPU,CampusClient.HFZY->"将保留 WebVPN 会话以便刷新。换账号请先退出登录。";
                default->"请连接东华校园网。若无 HTTPS 登录页，无法同步。";
            });
        };
        update.run();school.addActionListener(e->{password.setText("");user.setText("");update.run();});
        return login;
    }
    void autoRefresh(){
        if(!db.on("refresh")||db.get("date1").isBlank()||db.get("term").isEmpty())return;
        if(CampusClient.isWeb(db.count("school"))&&db.get("webOwner").isEmpty()){
            status="无法自动核对网页账号，请手动刷新。";draw();return;
        }
        if(!db.get("password").isEmpty()||CampusClient.isWeb(db.count("school")))sync(false,true,true);
    }
    void sync(boolean grades){sync(grades,false,false);}
    void sync(boolean grades,boolean partial,boolean auto){sync(grades,partial,auto,false);}
    void sync(boolean grades,boolean partial,boolean auto,boolean viaGateway){
        if(busy)return;
        JComboBox<String> school=new JComboBox<>(SCHOOLS);school.setSelectedIndex(db.get("owner").isEmpty()?CampusClient.CUSTOM:db.count("school"));
        JTextField user=new JTextField(CampusClient.isWeb(db.count("school"))?"":db.get("owner"),16);JPasswordField password=new JPasswordField(16);
        JPanel login=schoolForm(school,user,password);
        int target=week==0?db.current():week;
        String title=grades?"查询成绩":partial?"刷新第 "+target+" 周":"同步整学期课表";
        String termBefore=db.get("term"),stored=db.get("password");
        String date=db.get("date"+target);
        if(partial&&date.isBlank()){if(!auto)message("请先同步整学期课表，并选择校历范围内的周次。");return;}
        boolean prompt=stored.isBlank()&&!auto&&!(partial&&CampusClient.isWeb(db.count("school")))&&db.get("siteHome").isEmpty();
        String address,entry;
        while(true){
            if(prompt&&JOptionPane.showConfirmDialog(this,login,title,2,-1)!=0)return;
            try{
                address=school.getSelectedIndex()==CampusClient.CUSTOM?CampusClient.address(siteInput.getText()):"";
                entry=address.isEmpty()?"":gateway(address);break;
            }catch(IllegalArgumentException e){
                if(!auto)message("请填写有效且不同的 HTTPS 网址，不含参数或片段。");
                if(!prompt)return;
            }
        }
        int index=school.getSelectedIndex();
        final String home=address,vpnHome=entry;
        boolean vpn=CampusClient.isWeb(index);
        String id=vpn?"web:"+index:user.getText().trim();
        boolean keep=!vpn&&(!stored.isEmpty()||remember.isSelected());
        char[] secret;
        try{secret=stored.isEmpty()?password.getPassword():Services.unlock(stored);}
        catch(RuntimeException|LinkageError e){db.p.remove("password");if(save())status="登录信息失效，请重新登录。";draw();return;}
        password.setText("");
        if(!vpn&&(id.isEmpty()||secret.length==0)){Arrays.fill(secret,'\0');message("请输入账号和密码。");return;}
        boolean firstSite=index==CampusClient.CUSTOM&&db.get("owner").isEmpty();
        boolean different=!db.get("owner").isEmpty() && (db.count("school")!=index || !db.get("owner").equals(id));
        if(different&&CampusClient.isWeb(db.count("school"))){Arrays.fill(secret,(char)0);message("更换学校前请先退出网页登录。");return;}
        if(different&&partial){Arrays.fill(secret,(char)0);message("切换账号请先同步整学期课表。");return;}
        if(different&&JOptionPane.showConfirmDialog(this,"切换账号成功后，旧账号的课表和成绩将被清除。继续？","更换账号",0)!=0){Arrays.fill(secret,'\0');return;}
        busy=true;spin.start();status="正在连接"+SCHOOLS[index]+"…";draw();
        new SwingWorker<Void,Void>(){
            Feedback.Operation operation=vpn?Feedback.Operation.WEB:Feedback.Operation.LOGIN;
            WebResult result;
            String combinedStatus;
            List<Course> courses;List<Score> scores;String term,encrypted="",mode;List<WeekInfo> weeks;ScheduleParser.KbResult page;LocalDate start;
            protected Void doInBackground()throws Exception{
                CampusClient client=vpn?null:new CampusClient(index,Base64.getEncoder()::encodeToString);
                WebResult web=null;
                try{
                if(vpn){
                    try{web=result=DesktopWeb.portal(index,partial?date:"",auto,home,vpnHome,firstSite||viaGateway);}
                    catch(IOException failure){
                        if(firstSite)try{DesktopWeb.logout(index);}
                        catch(IOException cleanup){Feedback.record(Feedback.Operation.WEB,cleanup);}
                        throw failure;
                    }
                    if(partial&&web.main.isEmpty())throw new IOException("未识别到课表");
                    combinedStatus=web.summary();
                    if(!partial&&!web.grades.isEmpty())scores=web.grades;
                    if(web.main.isEmpty())return null;
                }
                else try{
                    client.login(id,new String(secret));
                    if(keep)encrypted=stored.isEmpty()?Services.protect(new String(secret)):stored;
                }
                catch(CampusClient.TableLogin site){
                    if(auto)throw new IOException("乘方教务需要手动网页登录");
                    web=DesktopWeb.tables(index,site.home,grades);
                }
                catch(CampusClient.VerificationRequired challenge){
                    Arrays.fill(secret,'\0');
                    if(auto)throw new IOException("需要验证码，请手动刷新");
                    encrypted=stored;
                    SwingUtilities.invokeLater(()->{status="请在华立教务窗口完成登录，验证后将自动同步。";draw();});
                    web=DesktopWeb.login(grades);
                }finally{Arrays.fill(secret,'\0');}
                    return applyResult(client,web);
                }catch(Feedback.PageFailure failure){
                    if(auto||web!=null||!CampusClient.needsHstcWeb(index,failure))throw failure;
                    operation=Feedback.Operation.WEB;
                    if(!different)encrypted=stored;
                    SwingUtilities.invokeLater(()->{status="请在韩山师范学院教务窗口完成验证。";draw();});
                    return applyResult(client,DesktopWeb.tables(index,CampusClient.HSTC_HOME,grades));
                }
            }
            private Void applyResult(CampusClient client,WebResult web)throws Exception{
                if(index==1&&web!=null&&!web.owner.isEmpty()&&!web.sameOwner(id))
                    throw new IOException("请使用相同的教务账号登录");
                operation=grades?Feedback.Operation.GRADES:partial?Feedback.Operation.WEEK:Feedback.Operation.SEMESTER;
                if(grades&&!vpn){
                    scores=ScoreParser.parse(web==null?client.fetchScores(""):web.html);
                    if(scores.stream().noneMatch(s->!s.name.isBlank()&&!s.score.isBlank()))throw new IOException("未识别到有效成绩");
                }else{
                    String html=web==null?client.fetchMainNew():web.main;term=ScheduleParser.extractXnxq(html);
                    mode=ScheduleParser.extractSjms(html);
                    if(term.isBlank()||mode.isBlank())throw new IOException("未识别到学期信息");
                    weeks=ScheduleParser.extractWeeks(html);
                    if(partial&&(!term.equals(termBefore)||target>weeks.size()||!weeks.get(target-1).date.equals(date)))
                        throw new IOException("校历已变化，请同步整学期课表");
                    start=LocalDate.parse(weeks.getFirst().date).with(DayOfWeek.MONDAY);
                    String raw=web==null?client.fetchKbHtml(mode,term,partial?date:"all"):web.html;
                    page=ScheduleParser.parseKbHtml(raw);
                    courses=page.courses;
                    if(courses.isEmpty()&&(!partial||(web!=null&&!vpn)||page.rows.isEmpty()||raw.contains("item-box")))throw new IOException("未识别到课表");
                    if(!partial&&((index==0&&!"classflow:table".equals(mode))||(index==1&&web!=null))){
                        try{
                            List<Score> marks=web!=null?web.grades:ScoreParser.parse(client.fetchScores(""));
                            if(marks.stream().noneMatch(s->!s.name.isBlank()&&!s.score.isBlank()&&!s.score.matches("[-—]+")))
                                throw web!=null?web.failure():new IOException("未读取到完整课表和成绩");
                            scores=marks;
                        }catch(IOException failure){
                            Feedback.record(Feedback.Operation.GRADES,failure);
                            combinedStatus="课表已同步，成绩读取失败，可在问题反馈发送匿名日志。";
                        }
                    }
                }
                return null;
            }
            protected void done(){
                spin.stop();
                Planner before=db.snapshot();
                int priorWeek=week,priorFilter=filter;
                JTextField priorMonday=monday;
                try{
                    get();
                    if(vpn&&!different&&!db.get("owner").isEmpty()&&!result.sameOwner(db.get("webOwner"))){
                        if(auto||(!db.get("webOwner").isEmpty()&&!result.owner.isEmpty()))
                            throw new IOException("请重新确认网页账号");
                        if(JOptionPane.showConfirmDialog(DesktopApp.this,WebResult.CONFIRM,"确认网页账号",0)!=0){
                            status="已取消，保留本地数据。";return;
                        }
                    }
                    if(different){db.clear();filter=0;}
                    if(vpn&&!result.owner.isEmpty())db.put("webOwner",result.owner);
                    if(partial)courses=WeekData.merge(db.remote,courses,target,weeks.size());
                    db.put("siteHome",home);db.put("vpnHome",vpnHome);
                    db.put("password",encrypted);
                    db.put("school",index);if(services.forecastPlace!=services.place())services.resetForecast();db.put("owner",id);
                    String now=LocalDateTime.now().format(DateTimeFormatter.ofPattern("MM-dd HH:mm"));
                    if(scores!=null){db.scores=new ArrayList<>(scores);filter=0;db.put("scoreDate",now);}
                    if(courses!=null){
                        db.remote=new ArrayList<>(courses);db.put("synced",now);
                        if(!partial){
                            db.put("remark",page.remark);
                            db.p.keySet().removeIf(k->k.toString().matches("slot[0-9]+"));
                            for(var row:page.rows)if(ClassRules.minutes(row.timeText)>=0)db.put("slot"+row.startSection,row.timeText);
                            db.start=start;db.put("term",term);db.put("weeks",weeks.size());
                            db.p.keySet().removeIf(k->k.toString().matches("date[0-9]+"));
                            for(WeekInfo w:weeks)db.put("date"+w.index,w.date);
                            monday=null;week=db.preferred();
                        }
                    }
                    db.saveOrRestore(before);
                    if(different){Feedback.clear();services.sent.clear();}
                    status=vpn&&!partial?combinedStatus:title+"成功"+(keep&&encrypted.isEmpty()?"。网页登录不保存密码。":"");
                    if(!vpn&&index==0&&!partial&&!grades)
                        status=combinedStatus!=null?combinedStatus:scores!=null?"课表和成绩已更新":status;
                    if(vpn&&!partial&&result.incomplete()){
                        Feedback.record(Feedback.Operation.WEB,result.failure());
                        status+="。可在问题反馈发送匿名日志给开发者。";
                    }
                }catch(Exception ex){
                    db.restore(before);week=priorWeek;filter=priorFilter;monday=priorMonday;
                    Throwable cause=ex.getCause()==null?ex:ex.getCause();
                    Feedback.Log log=Feedback.record(operation,cause);
                    String reason=cause instanceof IOException&&cause.getMessage()!=null&&cause.getMessage().matches("^[\\u4e00-\\u9fa5].{0,60}$")?cause.getMessage():"请检查网络和学校登录方式";
                    status=title+"失败："+reason+"。已保留本地数据。";
                    if(auto&&CampusClient.needsHstcWeb(index,cause))status="请手动刷新完成韩山师范学院网页验证。已保留原课表。";
                    if(auto&&vpn&&!"本地保存失败".equals(reason))status="网页刷新失败，请手动刷新并确认登录。已保留原课表。";
                    if(log!=null){
                        if(auto)status+=" 可通过问题反馈发送匿名日志。";
                        else report(log);
                    }
                }finally{busy=false;draw();}
            }
        }.execute();
    }
    public static void main(String[] args){
        SwingUtilities.invokeLater(()->{
            try{
                Path dir=Path.of(System.getenv("LOCALAPPDATA"),"ClassFlow");
                Path file=dir.resolve("planner.properties");
                Planner planner;
                while(true){
                    try{planner=new Planner(file);break;}
                    catch(IOException|IllegalArgumentException|DateTimeException failure){
                        Object[] choices={"重试","打开数据文件夹","保留原文件并新建","退出"};
                        int action=JOptionPane.showOptionDialog(null,"无法读取本机数据。请确认使用原 Windows 账户，检查文件权限和剩余空间。","课表通 · 恢复数据",-1,2,null,choices,choices[0]);
                        if(action<0||action==3)return;
                        if(action==1){if(Files.isDirectory(dir))Desktop.getDesktop().open(dir.toFile());continue;}
                        if(action==2&&Files.isRegularFile(file)&&JOptionPane.showConfirmDialog(null,
                            "旧文件将改名保留，无法用新密钥解密。新课表需要重新同步，手动课程不会自动恢复。继续？","新建本地数据",0,2)==0){
                            Path backup=Planner.archive(file);
                            JOptionPane.showMessageDialog(null,"已保留原文件："+backup);
                        }
                    }
                }
                DesktopApp app=new DesktopApp(planner);app.setVisible(true);app.services.start();
            }catch(Exception e){JOptionPane.showMessageDialog(null,"课表通启动失败："+e.getMessage());System.exit(1);}
        });
    }
}
