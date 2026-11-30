"""Run on a hosted runner. Check each distinct proof against each pending statement for its ID."""
from pathlib import Path
import hashlib,json,os,subprocess,tempfile
ROOT=Path(os.environ['GITHUB_WORKSPACE'])
reg=ROOT/'oma';out=[]
def fetch(url,path,expected):
 path.parent.mkdir(exist_ok=True,parents=True)
 r=subprocess.run(['curl','-fLsS','--max-time','35','--retry','2',url,'-o',str(path)],capture_output=True)
 if r.returncode:return None
 data=path.read_bytes();sha=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
 if expected and sha!=expected:raise ValueError('unexpected source hash for '+str(path))
 return sha
for c in json.loads((ROOT/'Verification/queued-checks.json').read_text()):
 id=c['id'];stmt=reg/'statements'/(id+'.lean');proof=reg/'proofs'/(id+'.lean')
 h=fetch(c['statementURL'],stmt,c['statementBlob']);p=fetch(c['proofURL'],proof,None)
 v={}
 if h and p:
  with tempfile.TemporaryDirectory() as d:
   vf=Path(d)/'verdict.json'
   try:
    subprocess.run(['bash','tools/check.sh','proofs/'+id+'.lean',str(vf)],cwd=reg,env={**os.environ,'OMA_FC':str(ROOT/'formal-conjectures')},capture_output=True,timeout=210)
    if vf.is_file():v=json.loads(vf.read_text())
   except subprocess.TimeoutExpired:v={'verdict':'timeout'}
 row={**c,'proofBlob':p,'verdict':v.get('verdict','source unavailable'),'reason':v.get('reason','')[:320]}
 if v.get('verdict')!='accepted':row['diagnostic']=v.get('log','')[-1100:]
 out.append(row);(ROOT/'queued-verdicts.json').write_text(json.dumps(out,indent=2)+'\n')
 print(id,c['parent'],row['verdict'],row['reason'][:80],flush=True)
