"""Connect every sieve row to an earlier node, checked leaf, or exact deletion receipt."""
from contextlib import ExitStack
from pathlib import Path
from mmap import mmap,ACCESS_READ
from tempfile import TemporaryFile
from shutil import copyfileobj
import json,sys

BASE=1<<31
JUMPS=3<<30
FLAGS={2**32-1:0,2**32-2:1,2**32-3:2}

def encode(folder):
    with ExitStack() as stack:
        def view(name):
            fh=stack.enter_context((folder/name).open('rb'))
            return stack.enter_context(mmap(fh.fileno(),0,access=ACCESS_READ)) if (folder/name).stat().st_size else b''
        def field(view,off,length):return int.from_bytes(view[off:off+length],'little')
        nodes,leaves,refs=map(view,['nodes.bin','receipts.terms','receipts.links'])
        assert len(nodes)%28==0 and len(leaves)%18==0 and len(refs)==len(nodes)//28*8
        nr,nl=len(nodes)//28,len(leaves)//18
        assert nr<BASE and nl<JUMPS-BASE
        out=stack.enter_context((folder/'graph.bin').open('wb'))
        # Keep grid deletions together. Their verification only needs the rough-number
        # atlas; the square and cubic rows only need the prime-count table.
        counts=[0,0,0]
        for off in range(4,len(refs),8):
            kind=FLAGS.get(field(refs,off,4))
            if kind is not None:counts[kind]+=1
        first=[0,counts[0],counts[0]+counts[1]]
        cursor=first.copy()
        streams=[stack.enter_context(TemporaryFile(dir=folder)) for _ in range(3)]
        for i in range(nr):
            off=i*28
            x,p,prev,v=field(nodes,off,7),field(nodes,off+7,3),field(nodes,off+10,3),field(nodes,off+13,7)
            left,right=field(refs,i*8,4),field(refs,i*8+4,4)
            def read(ref,xx,pp):
                if ref<BASE:
                    assert ref<i
                    z=ref*28
                    assert field(nodes,z,7)==xx and field(nodes,z+7,3)==pp
                    return field(nodes,z+13,7)
                j=ref-BASE;assert j<nl
                z=j*18
                assert field(leaves,z,7)==xx and field(leaves,z+7,3)==pp
                return field(leaves,z+10,7)
            before=read(left,x,prev)
            if right in FLAGS:
                kind=FLAGS[right];assert p>=prev and before>=v
                streams[kind].write(nodes[off:off+7]+nodes[off+10:off+13]+nodes[off+7:off+10]+(before-v).to_bytes(7,'little')+bytes([kind]))
                right=JUMPS+cursor[kind];cursor[kind]+=1
                assert right<2**32
            else:
                assert read(right,x//p,prev)+v==before
            out.write(nodes[off:off+20]+left.to_bytes(4,'little')+right.to_bytes(4,'little'))
        with (folder/'deletions.bin').open('wb') as losses:
            for kind,stream in enumerate(streams):
                assert cursor[kind]==first[kind]+counts[kind] and stream.tell()==21*counts[kind]
                stream.seek(0);copyfileobj(stream,losses,1024*1024)
        result={'rows':nr,'leaves':nl,'deletions':sum(counts),'square':counts[0],'cube':counts[1],'grid':counts[2]}
        (folder/'linked-dimensions.json').write_text(json.dumps(result,indent=2)+'\n')
        print(result)

if __name__=='__main__':encode(Path(sys.argv[1]))
