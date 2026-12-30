const fs=require("node:fs"),vm=require("node:vm"),assert=require("node:assert/strict");
const script=fs.readFileSync(__dirname+"/HualiWeb.js","utf8");
async function test(school,task){
    const origin=school===3?"https://webvpn.nepu.edu.cn":"https://hfzy.vpn.htc.edu.cn:10443";
    const root="/https/webvpn-sample/jsxsd/";
    const location=new URL(origin+root+"framework/xsMainV.htmlx");
    const document={URL:location.href,querySelector:()=>true,querySelectorAll:()=>[]};
    const window={},requests=[];
    const fetch=async(path,opts)=>{
        assert(path.startsWith(root));assert.equal(opts.mode,"same-origin");requests.push(path);
        const data=path.includes("xsMainV")?'<option value="2026-09-07">第1周</option>2026-2027-1 data-value="0123456789abcdef0123456789abcdef"':
            path.includes("cjcx")?'<table><tr><th>课程名称</th><th>学分</th><th>成绩</th></tr><tr><td>数学</td><td>3</td><td>90</td></tr></table>':
            "<tr><td>1~2节</td><td><div class='item-box'><p>数学</p>第1-16周</div></td></tr>";
        return {ok:true,url:origin+path,text:async()=>data};
    };
    const run=vm.runInNewContext(script,{document,window,location,URL,fetch});
    assert.equal(run(task,school),false);assert.equal(requests.length,0);
    document.querySelector=()=>null;
    assert.equal(run(task,7-school),false);
    assert.equal(run(task,school),true);
    await new Promise(resolve=>setImmediate(resolve));
    assert.match(window.__classflowResult.value,/^ok:/);
    assert(decodeURIComponent(window.__classflowResult.value).includes("数学"));
    assert.equal(requests.length,2);
    console.log(location.hostname,task,"passed");
}
Promise.all([3,4].flatMap(s=>["all","grades"].map(t=>test(s,t)))).catch(e=>{console.error(e);process.exitCode=1});
