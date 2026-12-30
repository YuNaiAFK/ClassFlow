// WebVPN: observe same-origin academic pages after user authentication.
 // Huali: only run after the user clicks Continue.
// Use the browser's own session, never pass cookies or form values to native code.
(function(task, school) {
    const vpn = school===3 || school===4;
    const suffix = school===3 ? ".nepu.edu.cn" : ".htc.edu.cn";
    if (vpn ? location.protocol!=="https:" || !location.hostname.endsWith(suffix) :
              location.origin !== "https://www.hltz.net") return false;
    let root = "/hlzy_jsxsd/", gradeTable;
    if (vpn) {
        if (window.__classflowResult && window.__classflowResult.value==="wait") return true;
        if (document.querySelector('input[type=password]:not([disabled])')) return false;
        const docs=[document];
        for(const frame of document.querySelectorAll("iframe,frame")){
            try{if(frame.contentDocument) docs.push(frame.contentDocument);}catch(_){}
        }
        let path, link;
        for(const doc of docs){
            if(task==="grades"){
                gradeTable=Array.from(doc.querySelectorAll("table")).find(t=>
                    /课程名称|课程名|科目名称/.test(t.textContent)&&/成绩/.test(t.textContent)&&
                    /学分/.test(t.textContent)&&t.rows.length>1&&!t.querySelector("input,form,table"));
                if(gradeTable)break;
            }
            for(const url of [doc.URL,...Array.from(doc.querySelectorAll("a[href]"),a=>a.href)]){
                let u;
                try{u=new URL(url);}catch(_){continue;}
                if(u.origin!==location.origin)continue;
                const match=u.pathname.match(/^(.*\/)(?:framework\/(?:xsMainV(?:_new)?|mainV_index_loadkb)\.htmlx|kscj\/cjcx_|xskb\/)/i)
                    ||u.pathname.match(/^(.*\/(?:\w+_)?jsxsd\/)/i);
                if(match){path=match[1];break;}
            }
            if(path)break;
            link=link||Array.from(doc.querySelectorAll("a[href]")).find(a=>
                /^(教务系统|教务管理系统|教学管理系统|本科教务系统)$/.test(a.textContent.trim())&&
                a.origin===location.origin&&a.pathname!==location.pathname);
        }
        if(!gradeTable&&!path){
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
    async function load(path, body) {
        const opts = {mode:"same-origin",credentials:"same-origin",cache:"no-store"};
        if (body) {
            opts.method = "POST";
            opts.headers = {"Content-Type":"application/x-www-form-urlencoded","X-Requested-With":"XMLHttpRequest"};
            opts.body = body;
        }
        const response = await fetch(root+path,opts);
        if (!response.ok || new URL(response.url).origin !== location.origin) throw Error();
        const text = await response.text();
        if (/type\s*=\s*["']?password/i.test(text)) throw Error();
        return text;
    }
    async function run() {
        if (task === "grades") {
            if(gradeTable)return "ok:|"+encodeURIComponent(gradeTable.outerHTML);
            await load("kscj/cjcx_frm");
            const html = await load("kscj/cjcx_list","kksj=&kcxz=&kcmc=&xsfs=all");
            const tables = html.match(/<table\b[^>]*>[\s\S]*?<\/table>/gi) || [];
            const grades = tables.find(t=>/课程|科目/.test(t) && t.includes("成绩"));
            if (!grades) throw Error();
            return "ok:|"+encodeURIComponent(grades);
        }
        const main = await load("framework/xsMainV_new.htmlx?t1=1");
        const mode = main.match(/data-value="([a-f0-9]{32})"/i);
        const term = main.match(/xnxqid="\+"(\d{4}-\d{4}-\d)/) || main.match(/(\d{4}-\d{4}-\d)/);
        const weeks = main.match(/<option value="\d{4}-\d{2}-\d{2}"[^>]*>\s*第[0-9一二三四五六七八九十两]+周/g);
        if (!mode || !term || !weeks || !/^(all|\d{4}-\d{2}-\d{2})$/.test(task)) throw Error();
        if (task!=="all" && !weeks.some(w=>w.includes(task))) throw Error();
        const html = await load("framework/mainV_index_loadkb.htmlx?rq="+task+"&sjmsValue="+mode[1]+"&xnxqid="+term[1]+"&xswk=false");
        const rows = html.match(/<tr\b[^>]*>[\s\S]*?<\/tr>/gi);
        if (!rows || (task==="all" && !html.includes("item-box"))) throw Error();
        const meta = 'data-value="'+mode[1]+'" '+term[1]+' '+weeks.join("</option>");
        return "ok:"+encodeURIComponent(meta)+"|"+encodeURIComponent(rows.join(""));
    }
    run().then(value=>state.value=value,()=>state.value="retry");
    return true;
})
