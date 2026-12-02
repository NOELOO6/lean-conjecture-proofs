import hashlib,json,subprocess,time,zipfile,os,shutil
from pathlib import Path
def fetch(path):
    repo=os.environ['GITHUB_REPOSITORY']
    assert os.environ['RUNNER_ENVIRONMENT']=='github-hosted'
    uri=f'repos/{repo}/actions/runs/46942686692'
    until=time.monotonic()+5400
    while time.monotonic()<until:
        r=subprocess.run(['gh','api',uri],capture_output=True)
        if r.returncode==0:
            run=json.loads(r.stdout)
            assert run['head_sha']=='b98032680bde861a78418f8a96697a5a47dddcd5'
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
