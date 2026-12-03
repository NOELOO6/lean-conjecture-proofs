import hashlib,json,subprocess,time,zipfile,os,shutil
from pathlib import Path
def fetch(path):
    repo=os.environ['GITHUB_REPOSITORY']
    assert os.environ['RUNNER_ENVIRONMENT']=='github-hosted'
    sha='86bf656d1d82597d63b602d6035a93fadfc600f8'
    index=f'repos/{repo}/actions/runs?per_page=60'
    uri=f'repos/{repo}/actions/runs/46954655315'
    until=time.monotonic()+5400
    while time.monotonic()<until:
        if uri is None:
            data=subprocess.run(['gh','api',index],capture_output=True)
            if data.returncode==0:
                for job in json.loads(data.stdout)['workflow_runs']:
                    if job['head_sha']==sha and job['path']=='.github/workflows/join-complete-shared-lower16.yml':
                        uri=f'repos/{repo}/actions/runs/{job["id"]}'
                        break
            if uri is None:
                time.sleep(25)
                continue
        r=subprocess.run(['gh','api',uri],capture_output=True)
        if r.returncode==0:
            run=json.loads(r.stdout)
            assert run['head_sha']==sha
            if run['status']=='completed':
                assert run['conclusion']=='success',run['conclusion']
                break
        time.sleep(25)
    else:raise TimeoutError(uri)
    label='checked-root-input-lower16'
    data=json.loads(subprocess.check_output(['gh','api',uri+'/artifacts?name='+label]))
    a,=[item for item in data['artifacts'] if item['name']==label and not item['expired']]
    archive=path.with_suffix('.zip')
    for attempt in range(4):
        with archive.open('w+b') as file:
            result=subprocess.run(['gh','api',f'repos/{repo}/actions/artifacts/{a["id"]}/zip'],stdout=file)
            file.seek(0)
            if result.returncode==0 and 'sha256:'+hashlib.file_digest(file,'sha256').hexdigest()==a['digest']:
                break
        time.sleep(5)
    else:raise ValueError('Lower archive failed download or digest check')
    with zipfile.ZipFile(archive) as z:
        stream=z.open(path.name)
    archive.unlink()
    return stream
