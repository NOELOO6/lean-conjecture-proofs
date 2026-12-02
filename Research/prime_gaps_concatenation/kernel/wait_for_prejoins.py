from pathlib import Path
import os, json, subprocess, time
from restore_census_checked import restore
repo = os.environ['GITHUB_REPOSITORY']
sources = Path('shared-lower16-sources.json')
runs = json.loads(sources.read_text())
deadline = time.monotonic()+1200
for kind,sha,n in [('Grid','ea2e69ec3a90ccd8877cd1842f813d79c719db27',4),('Rank','f1c972c1b9b838b8975a9c9c1a2621382e853b68',2)]:
    while True:
        q = subprocess.run(['gh','api',f'repos/{repo}/actions/runs?head_sha={sha}'],capture_output=True)
        jobs = [] if q.returncode else [j for j in json.loads(q.stdout)['workflow_runs'] if j['head_sha']==sha and j['path']==f'.github/workflows/prejoin-lower16-{kind}.yml']
        if jobs and jobs[0]['conclusion']=='success':
            run = jobs[0]['id']
            labels = [(f'joined-lower16-{kind}-{i}',1) for i in range(n)]
            if not any(k==run for k,v in runs):
                restore(repo,run,labels,Path.cwd())
                runs.append([run,labels])
            break
        if time.monotonic()>deadline or (jobs and jobs[0]['status']=='completed'):
            print(f'Checking missing {kind} joins on this runner',flush=True)
            break
        time.sleep(20)
sources.write_text(json.dumps(runs,indent=2)+'\n')
