from pathlib import Path
import hashlib
p=Path("SharedLower16Rough.lean")
s=p.read_bytes()
assert hashlib.sha256(s).hexdigest()=="ed638d8b70b6b9e7683f8d2fee26e55e88ec713e20468c947bc88965691b79b3"
a=s.splitlines(True)
i,=[j for j,line in enumerate(a) if line.startswith(b'  have same :')]
assert a[i].count(b'215443')==2 and b' at same' in a[i+1] and b'phi_flat' in a[i+2]
a[i:i+3]=[b'  exact h\n']
p.write_bytes(b''.join(a))
