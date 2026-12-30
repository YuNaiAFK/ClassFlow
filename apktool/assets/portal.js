(function(grades,origin){
  if(location.origin!==origin)return null;
  const tables=[], seen=new Set();
  function read(doc){
    if(!doc || seen.has(doc) || doc.location.origin!==origin || (origin==="http://10.10.0.122" && !/^\/jsxsd(\/|$)/.test(doc.location.pathname)))return;
    seen.add(doc);
    for(const f of doc.querySelectorAll("iframe,frame")){
      if(f.getClientRects().length)try{read(f.contentDocument);}catch(ignore){}
    }
    for(const table of doc.querySelectorAll("table")){
      if(!table.getClientRects().length || table.querySelector("input[type=password],table"))continue;
      const text=table.innerText.replace(/\s/g,"");
      if(grades? !(/课程名称|课程名|科目|课程/.test(text)&&/成绩/.test(text)):
                 !(/星期一|周一|礼拜一/.test(text)&&/星期五|周五|礼拜五/.test(text)))continue;
      const rows=[],spans=[];
      for(const tr of table.rows){
        if(!tr.getClientRects().length)continue;
        const row=[];
        let col=0;
        for(const cell of tr.cells){
          while(spans[col]>0){spans[col]--;row[col++]=[];}
          let blocks=[];
          if(cell.getClientRects().length){
            const nodes=grades?[]:Array.from(cell.querySelectorAll(".item-box,.kbcontent,.timetable_con")).filter(n=>n.getClientRects().length);
            for(const el of nodes.length?nodes:[cell]){
              const data=el.innerText.trim();
              if(!data)continue;
              for(const part of data.split(/\n\s*[-—]{4,}\s*\n/)){
                const field=key=>{
                  const node=el.querySelector('[title*="'+key+'"]');
                  return node && node.innerText ? node.innerText.trim() : "";
                };
                blocks.push([part.trim(),field("教师")||field("老师"),field("教室")||field("地点"),field("周次")]);
              }
            }
          }
          row[col]=blocks;spans[col]=cell.rowSpan-1;col++;
          for(let i=1;i<Math.min(cell.colSpan,32);i++)row[col++]=[];
        }
        rows.push(row);
      }
      tables.push(rows);
    }
  }
  read(document);
  return tables;
})
