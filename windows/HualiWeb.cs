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
    int generation;
    const string Home="https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx";
    bool Hanshan {get{return task=="hstc";}}
    string StartUrl {get{return Hanshan?"https://hscas.hstc.edu.cn/cas/login":Home;}}
    bool Trusted(string url){
        Uri u;
        return Uri.TryCreate(url,UriKind.Absolute,out u) && u.Scheme=="https" && (Hanshan?u.Host.EndsWith(".hstc.edu.cn",StringComparison.OrdinalIgnoreCase):u.Host=="www.hltz.net") && u.IsDefaultPort && u.UserInfo=="";
    }
    HualiWeb(string task){
        this.task=task;
        Text=Hanshan?"智慧韩园 · 韩山师范学院统一身份认证":"课表通  ·  华立教务  |  www.hltz.net";
        Font=new Font("Microsoft YaHei UI",10);
        StartPosition=FormStartPosition.CenterScreen; Width=1080;Height=760;
        MinimumSize=new Size(760,480);
        Icon=Icon.ExtractAssociatedIcon(Application.ExecutablePath);
        var bar=new Panel{Dock=DockStyle.Top,Height=72,Padding=new Padding(15,12,15,12),BackColor=Color.FromArgb(232,247,244)};
        hint.Text=Hanshan?"请在校方页面选择扫码登录。":"请使用与课表通相同的账号，在校方页面完成登录和验证码，再点击右侧按钮。";
        hint.Dock=DockStyle.Fill;hint.TextAlign=ContentAlignment.MiddleLeft;
        resume.Dock=DockStyle.Right;resume.Width=130;resume.Text=Hanshan?"打开教务系统":task=="grades"?"继续查询":"继续同步";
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
                generation++;resume.Enabled=false;
            };
            core.NavigationCompleted+=(s,e)=>{
                resume.Enabled=e.IsSuccess && Trusted(core.Source);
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
        int serial=generation;
        resume.Enabled=false;hint.Text="正在读取教务数据…";
        try{
            string js;
            using(var reader=new StreamReader(Assembly.GetExecutingAssembly().GetManifestResourceStream("HualiWeb.js")))js=reader.ReadToEnd();
            if(!Trusted(web.CoreWebView2.Source)||await web.ExecuteScriptAsync(js+"('"+task+"')")!="true")return;
            for(int i=0;i<120;i++){
                await Task.Delay(300);
                if(IsDisposed||serial!=generation)return;
                var result=await web.ExecuteScriptAsync("window.__classflowResult && window.__classflowResult.value");
                if(result=="\"wait\"")continue;
                if(result.StartsWith("\"ok:") && result.EndsWith("\"") && serial==generation){
                    Console.Out.WriteLine(result.Substring(1,result.Length-2));
                    Console.Out.Flush();Close();return;
                }
                break;
            }
        }catch(Exception){if(IsDisposed)return;}
        finally{
            if(!IsDisposed && serial==generation){
                resume.Enabled=true;hint.Text="未读到数据，请确认已登录并完成验证，再点继续。";
            }
        }
    }
    [STAThread] static void Main(string[] args){
        Application.EnableVisualStyles();Application.SetCompatibleTextRenderingDefault(false);
        Application.Run(new HualiWeb(args.Length==1 && (args[0]=="grades"||args[0]=="hstc")?args[0]:"all"));
    }
}
