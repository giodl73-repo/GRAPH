import init,{evaluate,engine_info} from './pkg/rcount_package_workbench.js';
let ready=false;
self.onmessage=({data})=>{
  if(!ready||!Number.isSafeInteger(data?.id)||typeof data.request!=='string')return;
  try{self.postMessage({type:'result',id:data.id,report:evaluate(data.request)});}
  catch(error){self.postMessage({type:'failed',id:data.id,message:String(error)});}
};
try{
  await init();
  const manifest={path:'manifest.json',bytes:[...new TextEncoder().encode('{}')]};
  const probe=JSON.parse(evaluate(JSON.stringify({files:[manifest]})));
  if(probe.kind!=='report'||probe.verification?.status!=='fail'||probe.replay?.kind!=='unavailable'){
    throw new Error('Rust verifier startup check failed.');
  }
  ready=true;
  self.postMessage({type:'ready',info:engine_info()});
}
catch(error){self.postMessage({type:'failed',message:String(error)});}
