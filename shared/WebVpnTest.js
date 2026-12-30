const fs=require("node:fs"),vm=require("node:vm"),assert=require("node:assert/strict");
const script=fs.readFileSync(__dirname+"/HualiWeb.js","utf8");
async function test(school,task,fail,status=0){
    const origin=school===3?"https://jwgl.webvpn.nepu.edu.cn":"https://hfzy.vpn.htc.edu.cn:10443";
    const root=school===3?"/jsxsd/":"/https/webvpn-sample/jsxsd/";
    const location=new URL(origin+root+"framework/xsMainV.htmlx");
    const document={URL:location.href,querySelector:()=>true,querySelectorAll:()=>[]};
    const window={},requests=[];
    const fetch=async(path,opts)=>{
        assert(path.startsWith(root));assert.equal(opts.mode,"same-origin");requests.push(path);
        if(fail&&path.includes(fail)){
            if(status===403)return {ok:false,status};
            if(status!==503||requests.filter(p=>p.includes(fail)).length===1)throw Error("unavailable");
        }
        const data=path.includes("xsMainV")?'<option value="2026-09-07">第1周</option>2026-2027-1 data-value="0123456789abcdef0123456789abcdef"':
            path.includes("cjcx")?'<table><tr><th>课程名称</th><th>学分</th><th>成绩</th></tr><tr><td>数学</td><td>3</td><td>90</td></tr></table>':
            "<tr><td>1~2节</td><td><div class='item-box'><p>数学</p>第1-16周</div></td></tr>";
        return {ok:true,url:origin+path,text:async()=>data};
    };
    const run=vm.runInNewContext(script,{document,window,location,URL,fetch});
    assert.equal(run(task,school),false);assert.equal(requests.length,0);
    document.querySelector=()=>null;
    const academic=document.URL;
    document.URL=origin+"/users/sign_in";
    document.body={innerText:"扫码登录"};
    assert.equal(run(task,school),false);
    document.URL=academic;
    document.body={innerText:""};
    document.querySelectorAll=q=>q==="iframe,frame"?[{contentDocument:{querySelector:()=>true}}]:[];
    assert.equal(run(task,school),false);
    assert.equal(requests.length,0);
    document.querySelectorAll=()=>[];
    if(task==="week")document.body.innerText="学号：TEST0001";
    assert.equal(run(task,7-school),false);
    assert.equal(run(task==="week"?"2026-09-07":task,school),true);
    await new Promise(resolve=>setImmediate(resolve));
    assert.match(window.__classflowResult.value,/^ok:/);
    assert(decodeURIComponent(window.__classflowResult.value).includes("数学"));
    const [,kb,grades]=window.__classflowResult.value.split("|");
    if(task==="week"){
        assert(requests[1].includes("rq=2026-09-07"));
        assert.equal(grades,"#TEST0001");assert(kb);assert.equal(requests.length,2);
        assert(!requests.some(path=>path.includes("cjcx")));return;
    }
    if(status===503){
        assert(kb&&grades);
        assert.equal(requests.length,5);
        assert.equal(requests.filter(p=>p.includes(fail)).length,2);
        assert.equal(new Set(requests).size,4);
        return;
    }
    if(status===403){
        assert(window.__classflowResult.value.startsWith(fail==="loadkb"?"ok:!S403!":"ok:!G403!"));
        assert.equal(requests.length,4);
        assert(fail==="loadkb"?!kb&&grades:kb&&!grades);return;
    }
    assert.equal(!!kb,fail!=="loadkb");
    assert.equal(!!grades,fail!=="cjcx_list");
    assert.equal(requests.length,fail?5:4);
    if(fail)assert(window.__classflowResult.value.startsWith(fail==="loadkb"?"ok:!S007!":"ok:!G007!"));
    assert(requests[1].includes("rq=all"));
    assert(requests[requests.length-1].includes("cjcx_list"));
    console.log(location.hostname,task,fail||"both","passed");
}
function gatewayTest(){
    const location=new URL("https://webvpn.example.edu.cn/portal");
    const document={URL:location.href,body:{innerText:"登录成功 我的资源"},querySelector:()=>null,querySelectorAll:()=>[]};
    const run=vm.runInNewContext(script,{document,window:{},location,URL});
    assert.equal(run("all",5,false,"https://jw.example.edu.cn",true),false);
    assert.equal(run("all",5,false,location.origin,true),"enter");
    assert.equal(run("all",5,false,location.origin,false),false);
    document.body.innerText="登录成功 我的资源 请使用微信扫码下载客户端";
    assert.equal(run("all",5,false,location.origin,true),"enter");
    document.body.innerText="扫码登录";assert.equal(run("all",5,false,location.origin,true),false);
    document.body.innerText="我的资源";
    const embedded={URL:location.href,body:{innerText:"扫码登录"},querySelector:()=>null,querySelectorAll:()=>[]};
    const middle={URL:location.href,body:{innerText:""},querySelector:()=>null,
        querySelectorAll:q=>q==="iframe,frame"?[{contentDocument:embedded},{contentDocument:document}]:[]};
    document.querySelectorAll=q=>q==="iframe,frame"?[{contentDocument:middle},{get contentDocument(){throw Error("cross origin");}}]:[];
    assert.equal(run("all",5,false,location.origin,true),false);
    embedded.URL="https://other.example.edu.cn/";
    assert.equal(run("all",5,false,location.origin,true),"enter");
    document.body.innerText="登录成功";document.querySelector=()=>true;
    assert.equal(run("all",5,false,location.origin,true),false);
}
gatewayTest();
Promise.all([3,4].flatMap(s=>[test(s,"week",""),...[403,503].flatMap(code=>["loadkb","cjcx_list"].map(f=>test(s,"all",f,code))),...["all","grades"].flatMap(t=>["","loadkb","cjcx_list"].map(f=>test(s,t,f)))] )).catch(e=>{console.error(e);process.exitCode=1});
