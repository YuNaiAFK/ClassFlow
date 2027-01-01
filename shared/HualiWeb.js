// WebVPN: observe same-origin academic pages after user authentication.
// Huali: read the authenticated timetable before opening the grades module.
// Use the browser's own session, never pass cookies or form values to native code.
(function(task, school, tableLogin, site, gateway, routed) {
    // Chengfang: use rendered academic tables, not guessed API paths.
    // Only transport mapped academic fields, never the source document.
    function readTables(docs){
        const clean=v=>String(v||"").replace(/[<>|]/g,"").trim().slice(0,200);
        const value=e=>clean(e.innerText||e.textContent);
        const date=d=>d.toISOString().slice(0,10);
        const day=n=>Number(n)||" 一二三四五六日天".indexOf(n);
        const lessons=[],marks=[];
        let end=0,term,start,finalDay,identified=!!tableLogin||!!window.__classflowTablePortal,invalid=false;
        function lesson(name,d,slot,w,room,teacher,hours=""){
            const sec=slot.match(/(\d{1,2})(?:\s*[-~至—,，]\s*(\d{1,2}))?/);
            if(!name||!sec||d<1||d>8){invalid=true;return;}
            const a=+sec[1],b=+(sec[2]||sec[1]);
            if(a<1||b<a||b>30){invalid=true;return;}
            const weeks=[];
            const normalized=w.replace(/[第次\s()（）]/g,"").replace(/[~～至—–]/g,"-").replace(/[，、;；]/g,",")
                .replace(/([周单双]),/g,"$1;");
            for(const group of normalized.split(";")){
                const span=group.replace(/[单双周]/g,"");
                if(!/^(\d{1,2}(-\d{1,2})?,)*\d{1,2}(-\d{1,2})?$/.test(span)){invalid=true;return;}
                for(const part of span.split(",")){
                    const [lo,hi=lo]=part.split("-").map(Number);
                    if(lo<1||hi<lo||hi>53){invalid=true;return;}
                    end=Math.max(end,hi);
                    for(let n=lo;n<=hi;n++)if(group.includes("单")?n%2:group.includes("双")?!(n%2):true)weeks.push(n);
                }
            }
            const times=(hours||slot).replace(/：/g,":").match(/(?:[01]?\d|2[0-3]):[0-5]\d/g);
            const time=times?times.slice(0,2).join("-"):"";
            if(weeks.length)lessons.push({name,d:d===8?7:d,a,b,weeks,room,teacher,time});
        }
        for(const doc of docs){
            const text=(doc.title||"")+" "+((doc.body&&(doc.body.innerText||doc.body.textContent))||"");
            if(/乘方|entss\.cn/i.test(text+" "+doc.URL))identified=true;
            const t=text.match(/(20\d\d)\s*[-—~至]\s*(20\d\d)\s*(?:学年)?\s*[-第]?\s*([一二三123])(?:学期)?/);
            if(t&&!term)term=t[1]+"-"+t[2]+"-"+day(t[3]);
            const total=text.match(/(?:教学周数|学期周数|总周数|本学期共|共计|共)\s*[:：]?\s*(\d{1,2})\s*(?:个教学)?周/);
            if(total&&+total[1]<=53)end=Math.max(end,+total[1]);
            const length=text.match(/(?:总教学周数|学期总周数|教学周数|总周数|学期周数)\s*[:：]\s*(\d{1,2})(?!\d)/);
            if(length&&+length[1]<=53)end=Math.max(end,+length[1]);
            const last=text.match(/(?:学期结束日期|学期结束时间|教学结束日期|学期截止日期)\s*[:：]?\s*(20\d\d)[年./-](\d{1,2})[月./-](\d{1,2})/);
            if(last){
                const candidate=new Date(Date.UTC(+last[1],last[2]-1,+last[3]));
                if(candidate.getUTCMonth()===last[2]-1&&candidate.getUTCDate()===+last[3])finalDay=candidate;
            }
            const first=text.match(/(?:开学日期|学期开始日期|第[一1]周(?:周一|星期一)?)\s*[:：(\[（]?\s*(20\d\d)[年./-](\d{1,2})[月./-](\d{1,2})/);
            if(!first&&!start&&t){
                const current=text.match(/(?:当前|本周为|今天是)\s*(?:是|为)?\s*第(\d{1,2})周/);
                if(current&&+current[1]>=1&&+current[1]<=53){
                    const now=new Date(Date.now()+8*3600000);
                    if(now.getUTCFullYear()===+t[1]||now.getUTCFullYear()===+t[2]){
                        now.setUTCDate(now.getUTCDate()-(now.getUTCDay()+6)%7-7*(+current[1]-1));
                        start=now;
                    }
                }
            }
            if(first&&!start){
                const dt=new Date(Date.UTC(+first[1],first[2]-1,+first[3]));
                if(dt.getUTCDay()===1&&dt.getUTCMonth()===first[2]-1)start=dt;
            }
            for(const opt of doc.querySelectorAll("option")){
                const numbered=value(opt).match(/^第(\d{1,2})周$/);
                if(numbered&&+numbered[1]<=53)end=Math.max(end,+numbered[1]);
                if(/^第[一1]周$/.test(value(opt))&&/^20\d\d-\d\d-\d\d$/.test(opt.value)){
                    const dt=new Date(opt.value+"T00:00:00Z");
                    if(dt.getUTCDay()===1)start=dt;
                }
            }
            for(const table of doc.querySelectorAll("table")){
                if(!table.rows||table.rows.length<2||table.querySelector("table"))continue;
                const rows=Array.from(table.rows,r=>Array.from(r.cells,value));
                const header=rows.findIndex(r=>r.some(c=>/^(课程名称|课程名|课程|科目名称|星期一|周一)$/.test(c.replace(/\s/g,""))));
                if(header<0)continue;
                const h=rows[header].map(c=>c.replace(/\s/g,"").replace(/[（(].*$/,""));
                const col=(...names)=>{for(const n of names)if(h.includes(n))return h.indexOf(n);return -1;};
                const name=col("课程名称","课程名","课程","科目名称"),grade=col("总评成绩","最终成绩","总成绩","课程成绩","成绩");
                const dow=col("星期","星期几","上课星期"),slot=col("节次","上课节次","节数"),week=col("周次","上课周次","教学周","上课周");
                const grid=col("周一","星期一");
                for(const row of rows.slice(header+1)){
                    const get=(...names)=>row[col(...names)]||"";
                    if(name>=0&&row[name]&&grade>=0&&row[grade]&&!/^[-—]+$/.test(row[grade])){
                        marks.push([row[name],get("课程性质","课程属性","课程类别","课程类型"),get("学分","课程学分"),row[grade],
                            get("考核方式","考试类型"),get("学年学期","开课学期","学期")||term||"",get("绩点","课程绩点","GPA")]);
                    }else if(name>=0&&row[name]&&dow>=0&&slot>=0&&week>=0){
                        const d=(row[dow]||"").match(/[1-7一二三四五六日天]/);
                        lesson(row[name],d?day(d[0]):0,row[slot]||"",row[week]||"",get("上课地点","教室","地点"),get("任课教师","授课教师","教师","老师"),get("上课时间","起止时间","时间"));
                    }else if(grid>0&&row.length===h.length&&/\d/.test(row[grid-1])){
                        for(let i=grid;i<Math.min(grid+7,row.length);i++){
                            if(!row[i]||/^[-—]+$/.test(row[i]))continue;
                            const lines=row[i].split(/\n+/).map(s=>s.trim());
                            const w=row[i].match(/(?:第)?[\d,，、~～至—–-]+周(?:[（(]?[单双]周?[）)]?)?/g);
                            const field=re=>((row[i].match(re)||[])[1]||"").trim();
                            lesson(lines[0].replace(/^课程名称[:：]/,""),i-grid+1,row[grid-1],w?w.join(","):"",
                                field(/(?:教室|地点)[:：]([^\n]+)/),field(/(?:教师|老师)[:：]([^\n]+)/));
                        }
                    }
                }
            }
        }
        if(!identified&&!lessons.length)return null;
        let schedule="",grades="";
        if(!invalid&&lessons.length&&start&&term){
            if(finalDay){
                const monday=Date.UTC(start.getUTCFullYear(),start.getUTCMonth(),start.getUTCDate());
                const count=Math.floor((+finalDay-monday)/604800000)+1;
                if(count>0&&count<=53)end=Math.max(end,count);
            }
            let meta="classflow:table "+term+" ";
            for(let n=1;n<=end;n++)meta+='<option value="'+date(new Date(+start+604800000*(n-1)))+'">第'+n+'周</option>';
            const html=lessons.map(c=>{
                const cells=Array(7).fill("<td></td>");
                cells[c.d-1]="<td><div class='item-box'><p>"+c.name+"</p><p>教师："+c.teacher+
                    "</p><span data-src='item1.png'>"+c.room+"</span>第"+c.weeks.join(",")+"周</div></td>";
                return "<tr><td>"+c.a+"~"+c.b+"节 "+c.time+"</td>"+cells.join("")+"</tr>";
            }).join("");
            schedule=encodeURIComponent(meta)+"|"+encodeURIComponent(html);
        }
        if(marks.length){
            const head=["课程名称","课程性质","学分","成绩","考试类型","学期","绩点"];
            grades=encodeURIComponent("<table id='dataList'>"+[head,...marks].map(row=>"<tr><td>"+row.join("</td><td>")+"</td></tr>").join("")+"</table>");
        }
        return {schedule,grades,missingDate:lessons.length&&!start};
    }

    const huali=location.origin==="https://www.hltz.net" && location.pathname.startsWith("/hlzy_jsxsd/");
    const preset=huali&&school===0&&!tableLogin;
    const custom=school===5;
    const vpn = custom || school===3 || school===4 || (school===1 && task!=="grades");
    const direct=tableLogin||school===1||school===2;
    const suffix = school===3 ? ".nepu.edu.cn" : ".htc.edu.cn";
    if (custom ? location.protocol!=="https:" || location.origin!==site : direct ? location.protocol!=="https:" || !(school===0?location.hostname==="www.hltz.net":school===1?location.hostname.endsWith(".hstc.edu.cn"):
            ["jwc.gzdhxy.com","10.10.0.122"].includes(location.hostname)) : vpn ? location.protocol!=="https:" || !location.hostname.endsWith(suffix) :
              location.origin !== "https://www.hltz.net") return false;
    if(school===0&&!tableLogin&&!huali)return false;
    if(preset){
        const password=document.querySelector("input[type=password]:not([disabled]),form[action*='LoginToXk']");
        if((password&&password.getClientRects().length)||
           !/\/framework\/xsMainV(?:_new)?\.htmlx/i.test(location.pathname))return false;
        if(window.__classflowTried===task)return false;
        window.__classflowTried=task;
    }
    const weekly=vpn&&/^\d{4}-\d{2}-\d{2}$/.test(task);
    // Only explicit labels in displayed academic text; never credentials or form values.
    const owners=new Set();
    function identify(doc){
        if(!vpn||!doc.body)return;
        const text=doc.body.innerText||doc.body.textContent||"";
        const re=/(?:^|[\s，,；;（(])(?:学生学号|学号|学籍号|学生编号)(?:\s*[:：]\s*|\s+)([A-Za-z0-9_-]{5,32})(?=[\s，,；;）)]|$)/g;
        let match;
        while((match=re.exec(text)))owners.add(match[1]);
        for(const label of doc.querySelectorAll("th,td,dt")){
            if(!/^(?:学号|学生学号|学籍号|学生编号)[:：]?$/.test((label.textContent||"").trim()))continue;
            const next=label.nextElementSibling;
            const id=next&&(next.textContent||"").trim();
            if(id&&/^[A-Za-z0-9_-]{5,32}$/.test(id))owners.add(id);
        }
    }
    const tagged=value=>owners.size>1?"identity":owners.size===1&&/^(ok|cf):/.test(value)?value+"#"+Array.from(owners)[0]:value;
    let root = "/hlzy_jsxsd/", gradeTable;
    if (vpn||direct) {
        if (window.__classflowResult && window.__classflowResult.value==="wait") return true;
        // Traverse only frames the browser allows us to read. Never follow a
        // cross-origin frame URL or loop over a cyclic document graph.
        const docs=[document],seen=new Set(docs);
        for(let i=0;i<docs.length&&docs.length<64;i++){
            const parent=docs[i];
            if(!parent.querySelectorAll)continue;
            for(const frame of parent.querySelectorAll("iframe,frame")){
                if(docs.length>=64)break;
                try{
                    const child=frame.contentDocument;
                    if(!child||seen.has(child))continue;
                    if(child.URL&&!/^about:(blank|srcdoc)$/.test(child.URL)&&new URL(child.URL,location.href).origin!==location.origin)continue;
                    seen.add(child);docs.push(child);
                }catch(_){}
            }
        }
        // The VPN and academic site each have their own login screen.
        // Never treat a portal shortcut or a login frame as an authenticated route.
        for(const doc of docs){
            const login=doc.querySelector('input[type=password]:not([disabled]),form[action*="LoginToXk"],input[autocomplete="one-time-code"],input[name*="captcha"]');
            const text=doc.body&&doc.body.innerText||"";
            const prompt=/扫码(?:登录|认证|验证)|(?:登录|认证|验证)二维码|请使用.{0,12}扫码(?!下载|安装|关注)/.test(text)
                ||(!/安全退出|退出登录|注销登录|登录成功|认证成功|我的资源|资源列表/.test(text)&&/账号登录|统一身份认证登录/.test(text));
            if((login&&(!login.getClientRects||login.getClientRects().length))||prompt){
                delete window.__classflowTried;
                return false;
            }
        }
        if(school===1){
            const text=(document.body?.innerText||"").trim();
            if(/^(?:(?:403|412)\s*[-:]?\s*)?(?:Forbidden\b|Access Denied\b|禁止访问|拒绝访问|访问被拒绝)/i.test(text))return "denied";
            if(location.hostname==="hscas.hstc.edu.cn"){
                // Let the native client decide whether it has already entered this route.
                const signed=/登录成功|认证成功|已成功登录|已经登录|已登录|安全退出|退出登录|注销登录|Log In Successful|successfully logged/i.test(text);
                if(!signed||/未登录|登录失败|认证失败|请重新登录|登录已过期/.test(text))return false;
                const links=Array.from(document.querySelectorAll("a[href]"));
                const target=links.find(a=>/^(教务系统|教务管理系统|教学管理系统|本科教务系统|教务系统（学生端）)$/.test(a.textContent.trim())
                    &&a.origin==="https://jwgl.hstc.edu.cn"&&!a.username&&!a.password);
                if(target&&!routed&&!window.__classflowAcademic){
                    window.__classflowAcademic=true;
                    location.assign(target.href);return false;
                }
                return "academic";
            }
        }
        docs.forEach(identify);
        if(owners.size>1){window.__classflowResult={value:"identity"};return true;}
        const hstcJsxsd=school===1&&docs.some(d=>/\/(?:\w+_)?jsxsd\/|\/framework\/xsMainV/i.test(d.URL||""));
        const detected=(huali&&!direct)||hstcJsxsd?null:readTables(docs);
        if(detected&&(school!==1||tableLogin||detected.schedule||detected.grades||detected.missingDate)){
            window.__classflowTablePortal=true;
            const links=[];
            for(const doc of docs)for(const a of doc.querySelectorAll("a[href]")){
                const label=a.textContent.trim();
                if(a.origin!==location.origin||(a.pathname===location.pathname&&a.search===location.search)||a.hash)continue;
                if((!detected.schedule&&/^(个人课表|学生课表|我的课表|学期课表|课表查询)$/.test(label))||
                   (!weekly&&!detected.grades&&/^(学生成绩|我的成绩|成绩查询|个人成绩查询|课程成绩查询)$/.test(label)))links.push(a.href);
            }
            const signature=JSON.stringify([location.href,links,detected,Array.from(owners)]);
            if(window.__classflowTried===signature)return false;
            window.__classflowTried=signature;
            const state=window.__classflowResult={value:"wait"};
            (async()=>{
                let result=detected,problem;
                const pages=docs.slice();
                for(const url of Array.from(new Set(links)).slice(0,2)){
                    if(weekly&&result.schedule)break;
                    try{
                        const html=await requestPage(url,{credentials:"same-origin",mode:"same-origin",cache:"no-store"});
                        const page=new DOMParser().parseFromString(html,"text/html");
                        if(page.querySelector("input[type=password]"))continue;
                        identify(page);
                        pages.push(page);
                        result=readTables(pages)||result;
                    }catch(e){problem=e;}
                }
                if(failureCode(problem)&&(!result.schedule||!weekly&&!result.grades)){
                    if(!vpn||weekly)return report(task==="grades"?"G":"S",problem);
                    return report(!result.schedule?"S":"G",problem,(result.schedule||"|")+"|"+result.grades);
                }
                if(!result.schedule&&!result.grades)return result.missingDate?"calendar":"tables";
                if(!vpn)return task==="grades"?(result.grades?"ok:|"+result.grades:"tables"):
                    (result.schedule?"ok:"+result.schedule:result.missingDate?"calendar":"tables");
                if(weekly)return result.schedule?"ok:"+result.schedule+"|":"tables";
                return "cf:"+(result.schedule||"|")+"|"+result.grades;
            })().then(v=>state.value=tagged(v),()=>state.value="tables");
            return true;
        }
        if(direct&&school!==1)return false;
        let path, link;
        root=null;
        for(const doc of docs){
            if(!gradeTable){
                gradeTable=Array.from(doc.querySelectorAll("table")).find(t=>
                    /课程名称|课程名|科目名称/.test(t.textContent)&&/成绩/.test(t.textContent)&&
                    /学分/.test(t.textContent)&&t.rows.length>1&&!t.querySelector("input,form,table"));
            }
            const routes=Array.from(doc.querySelectorAll("a[href]"),a=>a.href)
                .filter(h=>/\/(?:kscj\/cjcx_|xskb\/)/i.test(h));
            for(const url of [doc.URL,...routes]){
                let u;
                try{u=new URL(url);}catch(_){continue;}
                if(u.origin!==location.origin)continue;
                const match=u.pathname.match(/^(.*\/)(?:framework\/(?:xsMainV(?:_new)?|mainV_index_loadkb)\.htmlx|kscj\/cjcx_|xskb\/)/i)
                    ||(!/\/(?:login|sso|cas|auth|xk\/LoginToXk)(?:[./]|$)/i.test(u.pathname)&&u.pathname.match(/^(.*\/(?:\w+_)?jsxsd\/).+/i));
                if(match){path=match[1];break;}
            }
            if(path&&gradeTable)break;
            link=link||Array.from(doc.querySelectorAll("a[href]")).find(a=>
                /^(教务系统|教务管理系统|教学管理系统|本科教务系统|教务系统（学生端）|教务管理系统（学生端）)$/.test(a.textContent.trim())&&
                ((a.origin===location.origin&&(a.pathname!==location.pathname||a.search!==location.search))||
                 (school===1&&a.origin==="https://jwgl.hstc.edu.cn"&&location.hostname!=="webvpn.hstc.edu.cn")||
                 (school===3&&location.hostname==="webvpn.nepu.edu.cn"&&a.origin==="https://jwgl.webvpn.nepu.edu.cn")));
        }
        if(!gradeTable&&!path){
            // Never navigate away from an unfinished login or a verification screen.
            if(custom&&gateway&&!link&&docs.some(d=>d.body&&
                /安全退出|退出登录|注销登录|登录成功|认证成功|我的资源|资源列表/.test(d.body.innerText||"")&&
                !d.querySelector('input[type=password],input[autocomplete="one-time-code"],input[name*="captcha"]')))
                return "enter";
            if(link && !sessionStorage.getItem("classflow.entered")){
                sessionStorage.setItem("classflow.entered","1");location.assign(link.href);
            }
            return false;
        }
        if(path){
            if(path.startsWith("//"))return false;
            root=path;
            if(!gradeTable && window.__classflowTried===task+root)return false;
            window.__classflowTried=task+root;
        }
    }
    const state = window.__classflowResult = { value: "wait" };
    // Retry only idempotent academic reads, once. Never replay a login,
    // an authorization rejection, or a rate-limited request.
    function failureCode(e){
        return Number.isInteger(e)&&((e>=400&&e<=599)||[4,6,7,10,12,14].includes(e))?e:0;
    }
    function report(part,e,payload="||"){
        const code=failureCode(e);
        return code?"ok:!"+part+String(code).padStart(3,"0")+"!"+payload:"retry";
    }
    async function requestPage(path,opts){
        for(let attempt=0;attempt<2;attempt++){
            const controller=typeof AbortController==="function"&&typeof setTimeout==="function"?new AbortController():null;
            const timer=controller&&setTimeout(()=>controller.abort(),8000);
            let code;
            try{
                const response=await fetch(path,controller?Object.assign({},opts,{signal:controller.signal}):opts);
                if(!response.ok)throw failureCode(response.status)||10;
                if(new URL(response.url).origin!==location.origin)throw 10;
                return await response.text();
            }catch(err){
                code=controller&&controller.signal.aborted?4:failureCode(err)||7;
                if(attempt||![4,7,408,500,502,503,504].includes(code))throw code;
            }finally{if(controller)clearTimeout(timer);}
            if(typeof setTimeout==="function")await new Promise(done=>setTimeout(done,600));
        }
    }
    async function load(path, body) {
        const opts = {mode:"same-origin",credentials:"same-origin",cache:"no-store"};
        if (body) {
            opts.method = "POST";
            opts.headers = {"Content-Type":"application/x-www-form-urlencoded","X-Requested-With":"XMLHttpRequest"};
            opts.body = body;
        }
        const text = await requestPage(root+path,opts);
        if (/type\s*=\s*["']?password/i.test(text)) throw 12;
        if(vpn&&typeof DOMParser!=="undefined"&&/学号|学籍号|学生编号/.test(text)){
            const page=new DOMParser().parseFromString(text,"text/html");
            for(const tag of page.querySelectorAll("script,style,form"))tag.remove();
            identify(page);
        }
        return text;
    }
    // Some JSXSD installations default to the current term even with no published marks.
    // Use the school's term selector and keep one complete, normalized result.
    async function allTermGrades(){
        const parse=html=>new DOMParser().parseFromString(html,"text/html");
        const form=parse(await load("kscj/cjcx_frm"));
        const terms=[...new Set(Array.from(form.querySelectorAll("select[name=kksj] option,select#kksj option"),o=>o.value.trim())
            .filter(t=>/^20\d\d-20\d\d-[123]$/.test(t)))];
        const rows=[];
        const progress=window.__classflowResult;
        const query=async term=>{
            const doc=parse(await load("kscj/cjcx_list","kksj="+encodeURIComponent(term)+"&kcxz=&kcmc=&xsfs=all"));
            const table=Array.from(doc.querySelectorAll("table")).find(t=>!t.querySelector("table")&&
                /课程名称|课程名/.test(t.textContent.replace(/\s/g,""))&&t.textContent.includes("学分"));
            if(!table){
                if(/暂无数据|没有数据|未查询到|没有符合/.test(doc.body.textContent))return;
                throw Error();
            }
            let header;
            for(const row of table.rows){
                const cells=Array.from(row.cells,c=>c.textContent.replace(/\s+/g," ").trim());
                if(cells.some(c=>/^(课程名称|课程名)$/.test(c.replace(/\s/g,"")))){
                    header=cells.map(c=>c.replace(/\s/g,""));continue;
                }
                if(!header||cells.length<3)continue;
                const field=(...keys)=>{for(const key of keys){const v=cells[header.indexOf(key)];if(v)return v;}return "";};
                const name=field("课程名称","课程名"),score=field("成绩","总评成绩","最终成绩"),semester=field("开课学期","学期","学年学期")||term;
                if(!name||!score||/^[-—]+$/.test(score))continue;
                if(term&&semester!==term)throw Error();
                rows.push([name,field("课程性质","课程属性"),field("学分"),score,field("考试性质","考核方式"),semester,field("绩点","课程绩点")]);
            }
        };
        // The aggregate may end halfway through a term. Keep labelled historical
        // rows, then reconcile every listed term, including those already present.
        try{await query("");}catch(err){
            if(!terms.length||failureCode(err))throw err;
            rows.length=0;
        }
        if(terms.length&&rows.some(row=>!row[5]))rows.length=0;
        for(let i=0;i<terms.length;i++){
            progress.stage="terms";
            progress.count=(i+1)+"/"+terms.length;
            await query(terms[i]);
        }
        const unique=new Map(rows.map(row=>[JSON.stringify(row),row]));
        if(!rows.length)throw Error();
        const escape=v=>v.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
        return encodeURIComponent("<table id='dataList'>"+[["课程名称","课程性质","学分","成绩","考试类型","学期","绩点"],...unique.values()]
            .map(row=>"<tr><td>"+row.map(escape).join("</td><td>")+"</td></tr>").join("")+"</table>");
    }
    async function run(task) {
        if (task === "grades") {
            if((huali||vpn||school===1)&&typeof DOMParser!=="undefined")return "ok:|"+await allTermGrades();
            await load("kscj/cjcx_frm");
            const html = await load("kscj/cjcx_list","kksj=&kcxz=&kcmc=&xsfs=all");
            const tables = html.match(/<table\b[^>]*>[\s\S]*?<\/table>/gi) || [];
            const grades = tables.find(t=>/课程|科目/.test(t) && t.includes("成绩"));
            if (!grades) throw Error();
            return "ok:|"+encodeURIComponent(grades);
        }
        const main = await load("framework/xsMainV_new.htmlx?t1=1");
        const mode = main.match(/data-value\s*=\s*['"]([a-f0-9]{32})['"]/i);
        const term = main.match(/xnxqid="\+"(\d{4}-\d{4}-\d)/) || main.match(/(\d{4}-\d{4}-\d)/);
        const weeks = main.match(/<option\b[^>]*?\svalue\s*=\s*['"]\d{4}-\d{2}-\d{2}['"][^>]*>\s*第[0-9一二三四五六七八九十两]+周/gi);
        if (!mode || !term || !weeks || !/^(all|\d{4}-\d{2}-\d{2})$/.test(task)) throw Error();
        if (task!=="all" && !weeks.some(w=>w.includes(task))) throw Error();
        const html = await load("framework/mainV_index_loadkb.htmlx?rq="+task+"&sjmsValue="+mode[1]+"&xnxqid="+term[1]+"&xswk=false");
        const rows = html.match(/<tr\b[^>]*>[\s\S]*?<\/tr>/gi);
        if (!rows || (task==="all" && !html.includes("item-box"))) throw Error();
        const meta = 'data-value="'+mode[1]+'" '+term[1]+' '+weeks.join("</option>");
        return "ok:"+encodeURIComponent(meta)+"|"+encodeURIComponent(rows.join(""));
    }
    // Keep both requests in this authenticated document. Some portals use
    // server-side navigation state, so finish the schedule before querying grades.
    async function combined(){
        if(weekly){
            if(!root)throw Error();
            return (await run(task))+"|";
        }
        let schedule="",grades="",scheduleError,gradeError;
        if(root){
            try{schedule=await run("all");}catch(e){scheduleError=failureCode(e)||14;}
            try{grades=(await run("grades")).slice(4);}catch(e){gradeError=failureCode(e)||14;}
        }
        if(!grades&&!root&&!huali&&gradeTable)grades=encodeURIComponent(gradeTable.outerHTML);
        if(!schedule&&!grades){
            if(failureCode(scheduleError))return report("S",scheduleError);
            if(failureCode(gradeError))return report("G",gradeError);
            throw Error();
        }
        if(!schedule&&failureCode(scheduleError))return report("S",scheduleError,"||"+grades);
        if(!grades&&failureCode(gradeError))return report("G",gradeError,schedule.slice(3)+"|");
        if(vpn&&schedule&&!grades&&typeof DOMParser!=="undefined")return "cf:"+schedule+"|";
        return (schedule||"ok:|")+"|"+grades;
    }
    (vpn||(preset&&task==="all")?combined():run(task)).then(value=>state.value=tagged(value),
        err=>state.value=report(task==="grades"?"G":"S",failureCode(err)||14));
    return true;
})
