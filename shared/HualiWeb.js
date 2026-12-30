// Called only after the user clicks Continue on the school site.
// Use the browser's own session, never pass cookies or form values to native code.
(function(task) {
    if (location.origin !== "https://www.hltz.net") return false;
    const root = "/hlzy_jsxsd/";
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
