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
    readonly string request;
    int generation, school;
    string route="",coursePart="",scorePart="";
    bool HiddenTask {get{return task=="auto"||task=="logout";}}
    readonly Timer deadline=new Timer{Interval=30000};
    string marker="";
    bool Tables {get{return route!="";}}
    bool Partial {get{return coursePart!=""||scorePart!="";}}
    bool parked;
    async void Deliver(string data){
        pageError=0;
        if((school>=3||school==1)){
            parked=true;generation++;scan.Stop();deadline.Stop();Hide();
            web.CoreWebView2.Navigate("about:blank");
        }
        Console.Out.WriteLine(data);Console.Out.Flush();
        if(parked)await Task.Run(()=>Console.ReadLine());
        if(!IsDisposed)Close();
    }
    void FinishTables(){
        Deliver("ok:"+(coursePart==""?"|":coursePart)+"|"+scorePart+marker);
    }
    bool Portal {get{return Tables||school!=0;}}
    Uri site,vpn;
    bool entered,usedGateway,resumedVpn;
    readonly Button routeButton=new Button();
    static bool Same(Uri a,Uri b){return b!=null&&a.GetLeftPart(UriPartial.Authority)==b.GetLeftPart(UriPartial.Authority);}
    static bool CampusGateway(Uri u,Uri entry){
        if(entry==null||!(u.IsDefaultPort||u.Port==10443))return false;
        var domain=System.Text.RegularExpressions.Regex.Match(entry.Host,@"(?:^|\.)([a-z0-9-]+\.edu\.cn)$");
        if(!domain.Success)return false;
        var suffix="."+domain.Groups[1].Value;
        return u.Host.EndsWith(suffix,StringComparison.Ordinal)&&System.Text.RegularExpressions.Regex.IsMatch(
            u.Host.Substring(0,u.Host.Length-suffix.Length),@"^([a-z0-9-]+\.)*(webvpn[0-9]*|vpn[0-9]*|sso|cas|auth|authserver|ids|idp)$");
    }
    bool GatewayPage(Uri u){
        return site!=null&&(!Same(u,site)||Same(u,vpn)||System.Text.RegularExpressions.Regex.IsMatch(u.Host,@"^(webvpn|vpn)[0-9]*\."))
            &&!System.Text.RegularExpressions.Regex.IsMatch(u.AbsolutePath,@"/(framework|kscj|xskb|[a-z0-9_]*jsxsd)/",System.Text.RegularExpressions.RegexOptions.IgnoreCase);
    }
    void EnterSite(){entered=true;web.CoreWebView2.Navigate(site.AbsoluteUri);}
    void EnterVpn(){entered=false;usedGateway=true;web.CoreWebView2.Navigate(vpn.AbsoluteUri);}
    // Process exit codes only: 14000 + phase * 1000 + fixed reason (see Feedback.PageFailure).
    int pageError,phase=2;
    ulong navigation;
    int Phase(Uri u){
        if(System.Text.RegularExpressions.Regex.IsMatch(u.Host,@"^(sso|cas|hscas|auth|authserver|ids|idp)\."))return 3;
        if(GatewayPage(u)||(site==null&&(school>=3||school==1)&&System.Text.RegularExpressions.Regex.IsMatch(u.Host,@"^(webvpn|vpn)[0-9]*\.")))return 1;
        return 2;
    }
    static int Category(CoreWebView2WebErrorStatus error){
        switch(error){
            case CoreWebView2WebErrorStatus.HostNameNotResolved:return 3;
            case CoreWebView2WebErrorStatus.Timeout:return 4;
            case CoreWebView2WebErrorStatus.CertificateCommonNameIsIncorrect:
            case CoreWebView2WebErrorStatus.CertificateExpired:
            case CoreWebView2WebErrorStatus.ClientCertificateContainsErrors:
            case CoreWebView2WebErrorStatus.CertificateRevoked:
            case CoreWebView2WebErrorStatus.CertificateIsInvalid:return 5;
            case CoreWebView2WebErrorStatus.ServerUnreachable:
            case CoreWebView2WebErrorStatus.CannotConnect:return 6;
            case CoreWebView2WebErrorStatus.ConnectionAborted:
            case CoreWebView2WebErrorStatus.ConnectionReset:
            case CoreWebView2WebErrorStatus.Disconnected:return 7;
            case CoreWebView2WebErrorStatus.RedirectFailed:return 8;
            case CoreWebView2WebErrorStatus.ValidProxyAuthenticationRequired:return 9;
            case CoreWebView2WebErrorStatus.ErrorHttpInvalidServerResponse:return 10;
            case CoreWebView2WebErrorStatus.ValidAuthenticationCredentialsRequired:return 12;
            default:return 0;
        }
    }
    void Block(string url){
        pageError=14000+phase*1000+(url.StartsWith("https://",StringComparison.OrdinalIgnoreCase)?2:11);
        hint.Text="已阻止不受信任的跳转，请检查入口网址。";
    }
    string Guide {get{return site!=null&&site.Host=="www.hltz.net"?"请登录华立教务，验证后将自动同步课表和全部学期成绩。":site!=null?"请在校方网站自行登录，打开学期课表和成绩查询页。":VpnGuide;}}
    const string VpnGuide="① 登录 WebVPN   →   ② 登录教务系统   →   自动同步课表和成绩。若未跳转，请点开教务入口。";
    readonly Timer scan=new Timer{Interval=1500};
    const string Home="https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx";
    bool Hanshan {get{return task=="hstc";}}
    string StartUrl {get{return site!=null?site.AbsoluteUri:school==1?"https://hscas.hstc.edu.cn/cas/login":route=="lan"?"https://10.10.0.122/jsxsd":route=="dh"?"https://jwc.gzdhxy.com/":school==3?"https://jwgl.webvpn.nepu.edu.cn/":school==4?"https://hfzy.vpn.htc.edu.cn:10443/https/webvpn3fcd2ad6ffa12167dd64a6226077d35a/rod_hz_home/index":Hanshan?"https://hscas.hstc.edu.cn/cas/login":Home;}}
    const string Academic="https://jwgl.hstc.edu.cn/", HstcVpn="https://webvpn.hstc.edu.cn/";
    void HstcFailure(int reason){
        scan.Stop();generation++;resume.Enabled=false;
        if(!usedGateway&&new Uri(web.CoreWebView2.Source).Host=="jwgl.hstc.edu.cn"){
            usedGateway=true;web.CoreWebView2.Navigate(HstcVpn);return;
        }
        pageError=14000+phase*1000+reason;
        hint.Text=reason==13||reason==403||reason==412?"校方拒绝访问，请确认网络及校方授权后重试。已保留本地数据。":"连接失败，请检查网络后重新加载。";
    }
    bool Trusted(string url){
        Uri u;
        if(site!=null)return Uri.TryCreate(url,UriKind.Absolute,out u)&&u.UserInfo==""&&u.Scheme=="https"&&
            (Same(u,site)||Same(u,vpn)||CampusGateway(u,site)||CampusGateway(u,vpn));
        if(Tables)return Uri.TryCreate(url,UriKind.Absolute,out u)&&u.Scheme=="https"&&u.UserInfo==""&&u.IsDefaultPort&&
            (school==1?u.Host.EndsWith(".hstc.edu.cn",StringComparison.OrdinalIgnoreCase):school==2?
            (u.Host=="10.10.0.122"||u.Host=="jwc.gzdhxy.com"):u.Host=="www.hltz.net");
        if(Portal)return Uri.TryCreate(url,UriKind.Absolute,out u)&&u.Scheme=="https"&&u.UserInfo==""
            &&u.Host.EndsWith(school==1?".hstc.edu.cn":school==3?".nepu.edu.cn":".htc.edu.cn",StringComparison.OrdinalIgnoreCase)
            &&(u.IsDefaultPort||(u.Host=="hfzy.vpn.htc.edu.cn"&&u.Port==10443));
        return Uri.TryCreate(url,UriKind.Absolute,out u) && u.Scheme=="https" && (Hanshan?u.Host.EndsWith(".hstc.edu.cn",StringComparison.OrdinalIgnoreCase):u.Host=="www.hltz.net") && u.IsDefaultPort && u.UserInfo=="";
    }
    HualiWeb(string task){
        if(task.Contains(":")){
            string[] args=task.Split(':');task=args[1];
            request=args.Length==3?args[2]:task;
            if(args[0]=="1"||args[0]=="3"||args[0]=="4"||args[0]=="5")school=int.Parse(args[0]);
            else{route=args[0];school=route=="hstc"?1:route=="hltz"?0:2;}
        }
        scan.Tick+=(s,e)=>{if(resume.Enabled)Continue(null,e);};
        FormClosed+=(s,e)=>scan.Dispose();
        this.task=task;
        FormClosed+=(s,e)=>{if(pageError!=0&&Environment.ExitCode==0)Environment.ExitCode=pageError;};
        if(school==5&&task!="logout"){
            if(!Uri.TryCreate(Console.ReadLine(),UriKind.Absolute,out site)||site.Scheme!="https"||
                site.UserInfo!=""||site.Query!=""||site.Fragment!="")throw new ArgumentException();
            string entry=Console.ReadLine();
            if(!String.IsNullOrEmpty(entry)&&(!Uri.TryCreate(entry,UriKind.Absolute,out vpn)||vpn.Scheme!="https"||
                vpn.UserInfo!=""||vpn.Query!=""||vpn.Fragment!=""))throw new ArgumentException();
            usedGateway=Console.ReadLine()=="first"&&vpn!=null;
        }
        Text=site!=null?"课表通 · "+site.Authority:school==1?"课表通 · 智慧韩园":Tables?"课表通 · 乘方教务":Portal?(school==3?"东北石油大学":"合肥职业技术学院")+" · WebVPN":Hanshan?"智慧韩园 · 韩山师范学院统一身份认证":"课表通  ·  华立教务  |  www.hltz.net";
        Font=new Font("Microsoft YaHei UI",10);
        StartPosition=FormStartPosition.CenterScreen; Width=1080;Height=760;
        MinimumSize=new Size(760,480);
        Icon=Icon.ExtractAssociatedIcon(Application.ExecutablePath);
        var bar=new Panel{Dock=DockStyle.Top,Height=72,Padding=new Padding(15,12,15,12),BackColor=Color.FromArgb(232,247,244)};
        routeButton.Dock=DockStyle.Right;routeButton.Width=105;routeButton.Visible=false;
        routeButton.Click+=(s,e)=>{
            if(school==1){
                if(!usedGateway&&web.Source.Host=="hscas.hstc.edu.cn"){entered=true;web.CoreWebView2.Navigate(Academic);}
                else{usedGateway=true;web.CoreWebView2.Navigate(HstcVpn);}
                return;
            }
            if(GatewayPage(web.Source))EnterSite();else if(vpn!=null)EnterVpn();};
        hint.Text=Portal?Guide:Hanshan?"请在校方页面选择扫码登录。":"请使用与课表通相同的账号，在校方页面完成登录和验证码，再点击右侧按钮。";
        hint.Dock=DockStyle.Fill;hint.TextAlign=ContentAlignment.MiddleLeft;
        resume.Dock=DockStyle.Right;resume.Width=130;resume.Text=task=="week"?"刷新选中周":Portal?"同步课表和成绩":Hanshan?"打开教务系统":task=="grades"?"继续查询":"继续同步";
        resume.BackColor=Color.Teal;resume.ForeColor=Color.White;resume.FlatStyle=FlatStyle.Flat;
        resume.Enabled=false;if(Hanshan)resume.Click+=(s,e)=>web.CoreWebView2.Navigate("https://jwgl.hstc.edu.cn/");
        else resume.Click+=Continue;
        var reload=new Button{Text="重新加载",Dock=DockStyle.Right,Width=100,FlatStyle=FlatStyle.Flat};
        reload.Click+=(s,e)=>{
            if(web.CoreWebView2==null)return;
            if(school==1){
                scan.Stop();generation++;entered=usedGateway=resumedVpn=false;
                coursePart=scorePart=marker="";
                resume.Text=task=="week"?"刷新选中周":"同步课表和成绩";
            }
            web.CoreWebView2.Navigate(StartUrl);
        };
        bar.Controls.Add(hint);bar.Controls.Add(routeButton);bar.Controls.Add(reload);bar.Controls.Add(resume);
        web.Dock=DockStyle.Fill;Controls.Add(web);Controls.Add(bar);
        if(HiddenTask){
            ShowInTaskbar=false;Opacity=0;
            deadline.Tick+=(s,e)=>{Environment.ExitCode=pageError!=0?pageError:6;Close();};deadline.Start();
            FormClosed+=(s,e)=>deadline.Dispose();
        }
        Shown+=Init;
    }
    async void Init(object sender,EventArgs args){
        try{
            string dir=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"ClassFlow","WebView2");
            var env=await CoreWebView2Environment.CreateAsync(null,dir);
            var options=env.CreateCoreWebView2ControllerOptions();
            options.IsInPrivateModeEnabled=school<3&&school!=1;
            if((school>=3||school==1))options.ProfileName="ClassFlow"+school;
            await web.EnsureCoreWebView2Async(env,options);
            var core=web.CoreWebView2;
            if(task=="logout"){await core.Profile.ClearBrowsingDataAsync();Close();return;}
            core.Settings.IsPasswordAutosaveEnabled=false;core.Settings.IsGeneralAutofillEnabled=false;
            core.Settings.IsWebMessageEnabled=false;core.Settings.AreHostObjectsAllowed=false;
            core.NavigationStarting+=(s,e)=>{
                if(parked){e.Cancel=e.Uri!="about:blank";return;}
                navigation=e.NavigationId;
                if(!Trusted(e.Uri)){Block(e.Uri);e.Cancel=true;return;}
                pageError=0;phase=Phase(new Uri(e.Uri));
                scan.Stop();generation++;resume.Enabled=false;
                if(school==1){
                    string host=new Uri(e.Uri).Host;
                    usedGateway|=host=="webvpn.hstc.edu.cn";
                    entered|=host=="jwgl.hstc.edu.cn";
                    routeButton.Visible=true;
                    routeButton.Text=!usedGateway&&host=="hscas.hstc.edu.cn"?"进入教务":"WebVPN";
                    Text="韩山师范学院 · "+host;
                }
                if(site!=null){
                    Uri current=new Uri(e.Uri);
                    Text="课表通 · "+current.Authority;
                    bool gateway=GatewayPage(current);
                    usedGateway|=gateway;
                    routeButton.Visible=gateway||vpn!=null;
                    routeButton.Text=gateway?"进入教务":"WebVPN";
                }
            };
            core.NavigationCompleted+=(s,e)=>{
                if(parked||e.NavigationId!=navigation)return;
                if(!e.IsSuccess&&e.WebErrorStatus==CoreWebView2WebErrorStatus.OperationCanceled)return;
                resume.Enabled=e.IsSuccess&&Trusted(core.Source)&&e.HttpStatusCode<400;
                if(!resume.Enabled){
                    int reason=e.HttpStatusCode>=400&&e.HttpStatusCode<=599?e.HttpStatusCode:Category(e.WebErrorStatus);
                    if(school==1&&(reason==403||reason==412||reason==3||reason==4||reason==6||reason==7||reason==8)){
                        HstcFailure(reason);return;
                    }
                    pageError=14000+phase*1000+reason;
                    if(vpn!=null&&!usedGateway){EnterVpn();return;}
                    hint.Text="页面加载失败，请检查网络后重新加载。";return;
                }
                pageError=0;
                if(resume.Enabled&&GatewayPage(web.Source)){hint.Text="完成 WebVPN 认证后若未跳转，请点击「进入教务」。";scan.Start();return;}
                if(!Portal&&!Hanshan&&resume.Enabled){hint.Text="请完成华立教务登录，验证后将自动同步。";scan.Start();return;}
                if(Portal&&resume.Enabled){hint.Text=task=="week"?"确认登录后仅刷新选中周，不更新成绩。":Partial?"请打开另一项或保存已读取项":school==1?(usedGateway?"请在 WebVPN 中打开教务系统。":"请登录智慧韩园，认证成功后若未跳转，请点进入教务。"):Tables?"请登录并打开学期课表或成绩查询":Guide;scan.Start();return;}
                hint.Text=resume.Enabled?Hanshan?"请用微信或智慧韩园 App 扫码。认证后可尝试打开教务系统，不会自动同步。":"请确认已用同一账号完成校方登录和验证码，再点击继续。":"页面加载失败，请检查网络后重新加载。";
            };
            core.NewWindowRequested+=(s,e)=>{e.Handled=true;if(parked)return;if(Trusted(e.Uri))core.Navigate(e.Uri);else Block(e.Uri);};
            core.DownloadStarting+=(s,e)=>e.Cancel=true;
            core.PermissionRequested+=(s,e)=>e.State=CoreWebView2PermissionState.Deny;
            core.Navigate(usedGateway?vpn.AbsoluteUri:StartUrl);
        }catch(Exception){
            if(!IsDisposed){Environment.ExitCode=14001;Close();}
        }
    }
    async void Continue(object sender,EventArgs args){
        if(sender!=null&&Partial){FinishTables();return;}
        string message=school==1||Partial||GatewayPage(web.Source)?hint.Text:Tables?"请打开学期课表或成绩查询":Guide;
        int serial=generation;
        resume.Enabled=false;
        try{
            string js;
            using(var reader=new StreamReader(Assembly.GetExecutingAssembly().GetManifestResourceStream("HualiWeb.js")))js=reader.ReadToEnd();
            if(!Trusted(web.CoreWebView2.Source))return;
            if(sender!=null)await web.ExecuteScriptAsync("delete window.__classflowTried");
            var current=new Uri(web.CoreWebView2.Source);
            bool gateway=!entered&&GatewayPage(current);
            string origin=site==null?"null":"'"+current.GetLeftPart(UriPartial.Authority)+"'";
            string outcome=await web.ExecuteScriptAsync(js+"('"+(request??task)+"',"+school+","+(Tables?"true":"false")+","+origin+","+(gateway?"true":"false")+","+(entered||usedGateway?"true":"false")+")");
            if(IsDisposed||serial!=generation)return;
            if(school==1&&outcome=="\"denied\""){HstcFailure(13);return;}
            if(school==1&&outcome=="\"academic\""&&usedGateway&&!resumedVpn){
                resumedVpn=true;web.CoreWebView2.Navigate(HstcVpn);return;
            }
            if(school==1&&outcome=="\"academic\""&&!entered&&!usedGateway){
                entered=true;web.CoreWebView2.Navigate(Academic);return;
            }
            if(gateway&&outcome=="\"enter\""){EnterSite();return;}
            if(outcome!="true")return;
            if(!Portal)hint.Text="正在读取教务数据…";
            for(int i=0;i<900;i++){
                await Task.Delay(300);
                if(IsDisposed||serial!=generation)return;
                var result=await web.ExecuteScriptAsync("(()=>{const x=window.__classflowResult;return x&&x.value==='wait'&&x.stage==='terms'?'terms:'+x.count:x&&x.value})()");
                if(System.Text.RegularExpressions.Regex.IsMatch(result,"^\"terms:[0-9]+/[0-9]+\"$")){
                    hint.Text="正在同步全部学期成绩 "+result.Substring(7,result.Length-8);continue;
                }
                if(result=="\"wait\"")continue;
                if(result=="\"identity\""){
                    coursePart=scorePart=marker="";
                    if(HiddenTask){Environment.ExitCode=12;Close();return;}
                    message="检测到多个学号，已停止合并。请重新登录并确认账号。";resume.Text="重试";break;
                }
                if(result=="\"calendar\"")message="请打开含第一周日期的学期课表";
                if(result=="\"tables\"")message="请打开学期课表或成绩查询，使用完整列表。";
                if(result.StartsWith("\"cf:")&&result.EndsWith("\"")&&serial==generation){
                    int mark=result.LastIndexOf('#');
                    string next=mark<0?"":result.Substring(mark,result.Length-mark-1);
                    if(next!=marker){coursePart=scorePart="";marker=next;}
                    if(mark>=0)result=result.Substring(0,mark)+"\"";
                    var parts=result.Substring(4,result.Length-5).Split('|');
                    if(parts.Length!=3)return;
                    if(parts[0]!=""&&parts[1]!="")coursePart=parts[0]+"|"+parts[1];
                    if(parts[2]!="")scorePart=parts[2];
                    if(coursePart!=""&&scorePart!=""){FinishTables();return;}
                    message=coursePart==""?"已读取成绩，请打开学期课表":"已读取课表，请打开成绩查询";
                    resume.Text="保存已读取项";return;
                }
                if(result.StartsWith("\"ok:") && result.EndsWith("\"") && serial==generation){
                    Deliver(result.Substring(1,result.Length-2));return;
                }
                break;
            }
        }catch(Exception){if(IsDisposed)return;}
        finally{
            if(!IsDisposed && serial==generation){
                resume.Enabled=true;hint.Text=Portal?message:"请完成华立教务登录，验证后自动同步。若未同步，请点击继续。";
            }
        }
    }
    [STAThread] static void Main(string[] args){
        Application.EnableVisualStyles();Application.SetCompatibleTextRenderingDefault(false);
        Application.Run(new HualiWeb(args.Length==1 && System.Text.RegularExpressions.Regex.IsMatch(args[0],"^(([1345]|hstc|hltz|dh|lan):)?(grades|all)$|^[1345]:((auto|week):[0-9]{4}-[0-9]{2}-[0-9]{2}|logout)$|^hstc$")?args[0]:"all"));
    }
}
