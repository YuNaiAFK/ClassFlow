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
    const run=vm.runInNewContext(source,{location,document,URL,window});
    if(school===5)assert.equal(run(task,school,false,"https://other.example.edu"),false);
    assert.equal(run(task,school,school<3,location.origin),true);
    await new Promise(done=>setImmediate(done));
    return window.__classflowResult.value;
}
(async()=>{
    for(const id of [0,1,2,3,4,5]){
        for(const t of [list,grid]){
            const out=await check(id,"all",[t,scores]);
            assert.match(out,id<3?/^ok:classflow/:/^cf:classflow/);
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
