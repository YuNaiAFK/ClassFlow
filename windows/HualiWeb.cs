using System;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Drawing;
using System.IO;
using System.Reflection;
using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.WinForms;

sealed class HualiWeb : Form {
    readonly WebView2 web=new WebView2();
    readonly Button resume=new Button();
    readonly Label hint=new Label();
    readonly string task;
    int generation, school;
    string route="",coursePart="",scorePart="";
    bool Tables {get{return route!="";}}
    bool Partial {get{return coursePart!=""||scorePart!="";}}
    void FinishTables(){
        Console.Out.WriteLine("ok:"+(coursePart==""?"|":coursePart)+"|"+scorePart);
        Console.Out.Flush();Close();
    }
    bool Portal {get{return Tables||school!=0;}}
    const string Guide="① 登录 WebVPN   →   ② 登录教务系统   →   自动同步课表和成绩。若未跳转，请点开教务入口。";
    readonly Timer scan=new Timer{Interval=1500};
    const string Home="https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx";
    bool Hanshan {get{return task=="hstc";}}
    string StartUrl {get{return route=="hstc"?"https://jwgl.hstc.edu.cn/":route=="lan"?"https://10.10.0.122/jsxsd":route=="dh"?"https://jwc.gzdhxy.com/":school==3?"https://jwgl.webvpn.nepu.edu.cn/":school==4?"https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index":Hanshan?"https://hscas.hstc.edu.cn/cas/login":Home;}}
    bool Trusted(string url){
        Uri u;
        if(Tables)return Uri.TryCreate(url,UriKind.Absolute,out u)&&u.Scheme=="https"&&u.UserInfo==""&&u.IsDefaultPort&&
            (school==1?u.Host.EndsWith(".hstc.edu.cn",StringComparison.OrdinalIgnoreCase):school==2?
            (u.Host=="10.10.0.122"||u.Host=="jwc.gzdhxy.com"):u.Host=="www.hltz.net");
        if(Portal)return Uri.TryCreate(url,UriKind.Absolute,out u)&&u.Scheme=="https"&&u.UserInfo==""
            &&u.Host.EndsWith(school==3?".nepu.edu.cn":".htc.edu.cn",StringComparison.OrdinalIgnoreCase)
            &&(u.IsDefaultPort||(u.Host=="hfzy.vpn.htc.edu.cn"&&u.Port==10443));
        return Uri.TryCreate(url,UriKind.Absolute,out u) && u.Scheme=="https" && (Hanshan?u.Host.EndsWith(".hstc.edu.cn",StringComparison.OrdinalIgnoreCase):u.Host=="www.hltz.net") && u.IsDefaultPort && u.UserInfo=="";
    }
    HualiWeb(string task){
        if(task.Contains(":")){
            string[] args=task.Split(':');task=args[1];
            if(args[0]=="3"||args[0]=="4")school=int.Parse(args[0]);
            else{route=args[0];school=route=="hstc"?1:route=="hltz"?0:2;}
            scan.Tick+=(s,e)=>{if(resume.Enabled)Continue(null,e);};
            FormClosed+=(s,e)=>scan.Dispose();
        }
        this.task=task;
        Text=Tables?"课表通 · 乘方教务":Portal?(school==3?"东北石油大学":"合肥职业技术学院")+" · WebVPN":Hanshan?"智慧韩园 · 韩山师范学院统一身份认证":"课表通  ·  华立教务  |  www.hltz.net";
        Font=new Font("Microsoft YaHei UI",10);
        StartPosition=FormStartPosition.CenterScreen; Width=1080;Height=760;
        MinimumSize=new Size(760,480);
        Icon=Icon.ExtractAssociatedIcon(Application.ExecutablePath);
        var bar=new Panel{Dock=DockStyle.Top,Height=72,Padding=new Padding(15,12,15,12),BackColor=Color.FromArgb(232,247,244)};
        hint.Text=Portal?Guide:Hanshan?"请在校方页面选择扫码登录。":"请使用与课表通相同的账号，在校方页面完成登录和验证码，再点击右侧按钮。";
        hint.Dock=DockStyle.Fill;hint.TextAlign=ContentAlignment.MiddleLeft;
        resume.Dock=DockStyle.Right;resume.Width=130;resume.Text=Portal?"同步课表和成绩":Hanshan?"打开教务系统":task=="grades"?"继续查询":"继续同步";
        resume.BackColor=Color.Teal;resume.ForeColor=Color.White;resume.FlatStyle=FlatStyle.Flat;
        resume.Enabled=false;if(Hanshan)resume.Click+=(s,e)=>web.CoreWebView2.Navigate("https://jwgl.hstc.edu.cn/");
        else resume.Click+=Continue;
        var reload=new Button{Text="重新加载",Dock=DockStyle.Right,Width=100,FlatStyle=FlatStyle.Flat};
        reload.Click+=(s,e)=>{if(web.CoreWebView2!=null)web.CoreWebView2.Navigate(StartUrl);};
        bar.Controls.Add(hint);bar.Controls.Add(reload);bar.Controls.Add(resume);
        web.Dock=DockStyle.Fill;Controls.Add(web);Controls.Add(bar);
        Shown+=Init;
    }
    async void Init(object sender,EventArgs args){
        try{
            string dir=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"ClassFlow","WebView2");
            var env=await CoreWebView2Environment.CreateAsync(null,dir);
            var options=env.CreateCoreWebView2ControllerOptions();
            options.IsInPrivateModeEnabled=true;
            await web.EnsureCoreWebView2Async(env,options);
            var core=web.CoreWebView2;
            core.Settings.IsPasswordAutosaveEnabled=false;core.Settings.IsGeneralAutofillEnabled=false;
            core.Settings.IsWebMessageEnabled=false;core.Settings.AreHostObjectsAllowed=false;
            core.NavigationStarting+=(s,e)=>{
                if(!Trusted(e.Uri)){e.Cancel=true;hint.Text="已阻止跳转至校外站点。";return;}
                scan.Stop();generation++;resume.Enabled=false;
            };
            core.NavigationCompleted+=(s,e)=>{
                resume.Enabled=e.IsSuccess && Trusted(core.Source);
                if(Portal&&resume.Enabled){hint.Text=Partial?"请打开另一项或保存已读取项":Tables?"请登录并打开学期课表或成绩查询":Guide;scan.Start();return;}
                hint.Text=resume.Enabled?Hanshan?"请用微信或智慧韩园 App 扫码。认证后可尝试打开教务系统，不会自动同步。":"请确认已用同一账号完成校方登录和验证码，再点击继续。":"页面加载失败，请检查网络后重新加载。";
            };
            core.NewWindowRequested+=(s,e)=>{e.Handled=true;if(Trusted(e.Uri))core.Navigate(e.Uri);};
            core.DownloadStarting+=(s,e)=>e.Cancel=true;
            core.PermissionRequested+=(s,e)=>e.State=CoreWebView2PermissionState.Deny;
            core.Navigate(StartUrl);
        }catch(Exception){
            if(!IsDisposed){Environment.ExitCode=2;Close();}
        }
    }
    async void Continue(object sender,EventArgs args){
        if(sender!=null&&Partial){FinishTables();return;}
        string message=Partial?hint.Text:Tables?"请打开学期课表或成绩查询":Guide;
        int serial=generation;
        resume.Enabled=false;if(!Portal)hint.Text="正在读取教务数据…";
        try{
            string js;
            using(var reader=new StreamReader(Assembly.GetExecutingAssembly().GetManifestResourceStream("HualiWeb.js")))js=reader.ReadToEnd();
            if(!Trusted(web.CoreWebView2.Source))return;
            if(Portal&&sender!=null)await web.ExecuteScriptAsync("delete window.__classflowTried");
            if(await web.ExecuteScriptAsync(js+"('"+task+"',"+school+","+(Tables?"true":"false")+")")!="true")return;
            for(int i=0;i<(Portal?240:120);i++){
                await Task.Delay(300);
                if(IsDisposed||serial!=generation)return;
                var result=await web.ExecuteScriptAsync("window.__classflowResult && window.__classflowResult.value");
                if(result=="\"wait\"")continue;
                if(result=="\"calendar\"")message="请打开含第一周日期的学期课表";
                if(result=="\"tables\"")message="请打开学期课表或成绩查询，使用完整列表。";
                if(result.StartsWith("\"cf:")&&result.EndsWith("\"")&&serial==generation){
                    var parts=result.Substring(4,result.Length-5).Split('|');
                    if(parts.Length!=3)return;
                    if(parts[0]!=""&&parts[1]!="")coursePart=parts[0]+"|"+parts[1];
                    if(parts[2]!="")scorePart=parts[2];
                    if(coursePart!=""&&scorePart!=""){FinishTables();return;}
                    message=coursePart==""?"已读取成绩，请打开学期课表":"已读取课表，请打开成绩查询";
                    resume.Text="保存已读取项";return;
                }
                if(result.StartsWith("\"ok:") && result.EndsWith("\"") && serial==generation){
                    Console.Out.WriteLine(result.Substring(1,result.Length-2));
                    Console.Out.Flush();Close();return;
                }
                break;
            }
        }catch(Exception){if(IsDisposed)return;}
        finally{
            if(!IsDisposed && serial==generation){
                resume.Enabled=true;hint.Text=Portal?message:"未读到数据，请确认已登录并完成验证，再点继续。";
            }
        }
    }
    [STAThread] static void Main(string[] args){
        Application.EnableVisualStyles();Application.SetCompatibleTextRenderingDefault(false);
        Application.Run(new HualiWeb(args.Length==1 && System.Text.RegularExpressions.Regex.IsMatch(args[0],"^(([34]|hstc|hltz|dh|lan):)?(grades|all)$|^hstc$")?args[0]:"all"));
    }
}
