"""Distribute exact sieve hints without downloading unrelated tiles on each runner."""
from pathlib import Path
import struct
def header(f):
    first=f.read(16)
    width,tiles,levels,planes=struct.unpack('<4I',first)
    assert 0<width<65535 and width%16==0 and 1<levels<65536 and planes==levels.bit_length()
    return first+f.read(levels*4),tiles,levels*4,width//8*planes+levels*4
def split(src,out,skip,parts):
    out=Path(out);out.mkdir(exist_ok=True,parents=True)
    with Path(src).open('rb') as f:
        h,n,c,size=header(f)
        assert f.seek(0,2)==len(h)+n*size
        (out/'header.bin').write_bytes(h)
        for part in range(parts):
            with (out/f'packet-{part}.bin').open('wb') as g:
                g.write(h)
                for j in range(skip+part,n,parts):
                    f.seek(len(h)+j*size-c)
                    g.write(struct.pack('<I',j))
                    g.write(f.read(c+size))
def materialize(src,destination):
    with Path(src).open('rb') as f,Path(destination).open('wb') as g:
        h,n,c,size=header(f);g.write(h);g.truncate(len(h)+n*size)
        ids=set()
        while raw:=f.read(4):
            j=struct.unpack('<I',raw)[0]
            assert 0<j<n and j not in ids
            data=f.read(c+size);assert len(data)==c+size
            g.seek(len(h)+j*size-c);g.write(data);ids.add(j)
    return ids
if __name__=='__main__':
    import sys
    split(sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]))
