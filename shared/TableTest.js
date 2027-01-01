const fs=require("node:fs"),vm=require("node:vm"),assert=require("node:assert/strict");
const source=fs.readFileSync(__dirname+"/HualiWeb.js","utf8");
function table(rows){
    return {rows:rows.map(r=>({cells:r.map(innerText=>({innerText}))})),querySelector:()=>null};
}
const list=table([["课程名称","星期","上课节次","上课周次","任课教师","教室"],
    ["线性代数","星期三","第3-4节","1-16周(单)","示例教师","A201"]]);
const grid=table([["节次","星期一","星期二","星期三"],["3~4节","","","线性代数\n1-16周(单)\n教师：示例教师\n教室：A201"]]);
const scores=table([["课程名","成绩","总评成绩","课程学分","课程绩点","学年学期"],["线性代数","80","88","3","3.5","2026-2027-1"]]);
async function check(school,task,tables,calendar="第一周：2026-09-07"){
    const location=new URL(["https://www.hltz.net/","https://jwgl.hstc.edu.cn/","https://jwc.gzdhxy.com/","https://jwgl.webvpn.nepu.edu.cn/","https://hfzy.vpn.htc.edu.cn:10443/","https://portal.example.edu:10443/"][school]);
    const document={URL:location.href,title:"乘方教学服务系统",body:{innerText:"2026-2027学年第一学期 "+calendar},
        querySelector:()=>null,querySelectorAll:q=>q==="table"?tables:[]};
    const window={};
    if(school===5){
        const inner={...document};
        const middle={...document,querySelectorAll:q=>q==="iframe,frame"?[{contentDocument:inner}]:[]};
        document.querySelectorAll=q=>q==="iframe,frame"?[{contentDocument:middle}]:[];
    }
    const run=vm.runInNewContext(source,{location,document,URL,window});
    if(school===5)assert.equal(run(task,school,false,"https://other.example.edu"),false);
    assert.equal(run(task,school,school<3,location.origin),true);
    await new Promise(done=>setImmediate(done));
    return window.__classflowResult.value;
}
async function huali(school,aggregate,proxy=false){
    const location=new URL(school===1&&proxy?"https://webvpn.hstc.edu.cn/https/example/jsxsd/framework/xsMainV.htmlx":school===1?"https://jwgl.hstc.edu.cn/jsxsd/framework/xsMainV.htmlx":proxy?"https://webvpn.example.edu.cn/https/route/jsxsd/framework/xsMainV.htmlx":"https://www.hltz.net/hlzy_jsxsd/framework/xsMainV.htmlx");
    const window={},calls=[];
    const document={URL:location.href,body:{innerText:""},querySelector:()=>null,querySelectorAll:()=>[]};
    const terms=["2026-2027-1","2025-2026-2","2025-2026-1","2024-2025-2"];
    class DOMParser{
        parseFromString(raw){
            if(raw==="form")return {querySelectorAll:()=>terms.map(value=>({value}))};
            const rows=[["开课学期","课程名称","成绩","学分","绩点"]];
            for(const [term,name] of JSON.parse(raw))if(term!==terms[0])rows.push([term,name,"90","2","4"]);
            const grade={rows:rows.map(r=>({cells:r.map(textContent=>({textContent}))})),textContent:rows.join(),querySelector:()=>null};
            return {querySelectorAll:()=>[grade]};
        }
    }
    const fetch=async(path,opts)=>{
        const url=new URL(path,location);
        assert.equal(url.origin,location.origin);
        assert.equal(opts.credentials,"same-origin");
        let text;
        if(path.includes("xsMainV_new"))text='<option value="2026-09-07">第1周</option>2026-2027-1 data-value="0123456789abcdef0123456789abcdef"';
        else if(path.includes("loadkb"))text='<tr><td>1~2节</td><td><div class="item-box">测试课</div></td></tr>';
        else if(path.endsWith("cjcx_frm"))text="form";
        else{
            assert(path.endsWith("cjcx_list"));
            const term=new URLSearchParams(opts.body).get("kksj");calls.push(term);
            text=JSON.stringify(term?[[term,"甲课"],[term,"乙课"]]:aggregate?terms.slice(1,3).map(t=>[t,"甲课"]):[]);
        }
        return {url:url.href,ok:true,text:async()=>text};
    };
    const run=vm.runInNewContext(source,{location,document,URL,window,fetch,DOMParser});
    assert(run("all",school,false,location.origin));
    await new Promise(done=>setImmediate(done));
    const result=decodeURIComponent(window.__classflowResult.value);
    assert.match(result,/^ok:.*item-box.*dataList/);
    for(const term of terms.slice(1))assert(result.includes(term));
    assert.deepEqual(calls,["",...terms]);
    for(const name of ["甲课","乙课"])assert.equal(result.split(name).length-1,3);
}
(async()=>{
    function hstc(host,innerText,login=false){
        const location=new URL("https://"+host+"/");
        const document={URL:location.href,body:{innerText},querySelector:()=>login?{}:null,querySelectorAll:()=>[]};
        const run=vm.runInNewContext(source,{location,document,URL,window:{}});
        return run("all",1,false,null);
    }
    function checkCasLink(destination,routed,login,expected){
        const location=new URL("https://hscas.hstc.edu.cn/cas/login");
        const link=Object.assign(new URL(destination),{textContent:"教务系统"});
        const document={URL:location.href,body:{innerText:"安全退出 我的应用"},
            querySelector:()=>login?{}:null,querySelectorAll:q=>q==="a[href]"?[link]:[]};
        const jumps=[];
        location.assign=url=>jumps.push(url);
        const run=vm.runInNewContext(source,{location,document,URL,window:{}});
        run("all",1,false,null,false,routed);
        assert.deepEqual(jumps,expected);
    }
    const academic="https://jwgl.hstc.edu.cn/jsxsd/";
    checkCasLink(academic,false,false,[academic]);
    checkCasLink(academic,true,false,[]);
    checkCasLink(academic,false,true,[]);
    checkCasLink("https://jwgl.hstc.edu.cn.example.org/",false,false,[]);
    assert.equal(hstc("hscas.hstc.edu.cn","登录成功"),"academic");
    assert.equal(hstc("hscas.hstc.edu.cn","账号登录",true),false);
    assert.equal(hstc("hscas.hstc.edu.cn","扫码登录"),false);
    assert.equal(hstc("hscas.hstc.edu.cn","安全退出 我的应用 教务系统"),"academic");
    assert.equal(hstc("hscas.hstc.edu.cn","登录已过期 安全退出"),false);
    assert.equal(hstc("jwgl.hstc.edu.cn","Forbidden\nYou don't have permission"),"denied");
    assert.equal(hstc("webvpn.hstc.edu.cn","403 Forbidden"),"denied");
    assert.equal(hstc("hscas.hstc.edu.cn.example.org","登录成功"),false);
    for(const aggregate of [true,false])for(const school of [1,5])await huali(school,aggregate,true);
    for(const id of [0,1,5])for(const aggregate of [true,false])await huali(id,aggregate);
    for(const id of [0,1,2,3,4,5]){
        for(const t of [list,grid]){
            const out=await check(id,"all",[t,scores]);
            assert.match(out,id<3&&id!==1?/^ok:classflow/:/^cf:classflow/);
            assert(decodeURIComponent(out).includes("第1,3,5,7,9,11,13,15周"));
            assert(decodeURIComponent(out).includes(">第16周</option>"));
            if(id===4&&process.argv[2])fs.writeFileSync(process.argv[2],"ok:"+out.slice(3));
        }
        assert(decodeURIComponent(await check(id,"grades",[scores])).includes("88"));
        const special=table([["课程名称","星期","上课节次","周次","上课时间"],["实验","周三","13-14","1-8周(单)，9-16周(双)","21:10-22:30"]]);
        const mixed=decodeURIComponent(await check(id,"all",[special]));
        assert(mixed.includes("第1,3,5,7,10,12,14,16周")&&mixed.includes("13~14节 21:10-22:30"));
        const byDate=await check(id,"all",[list],"第一周：2026-09-07 学期结束日期：2027-01-24");
        assert(decodeURIComponent(byDate).includes(">第20周</option>"));
        if(id>=3){
            assert((await check(id,"all",[list],"第一周：2026-09-07 学号 TEST0001；")).endsWith("#TEST0001"));
            assert.equal(await check(id,"all",[list],"第一周：2026-09-07 学号：TEST0001 学号：TEST0002"),"identity");
        }
        const extended=await check(id,"all",[list],"第一周：2026-09-07 本学期共20周");
        assert(decodeURIComponent(extended).includes(">第20周</option>"));
        assert.equal(await check(id,"all",[list],""),"calendar");
        assert.equal(await check(id,"all",[]),"tables");
    }
    console.log("Chengfang simulated tables passed");
})().catch(e=>{console.error(e);process.exitCode=1});
