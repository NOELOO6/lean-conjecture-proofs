"""List all local source dependencies in the order required by Lean, including public imports."""
from pathlib import Path
import re
import sys
def source_order(names,directories):
    order={}
    def visit(name):
        if name in order:return
        src=next((base/(name+'.lean') for base in directories if (base/(name+'.lean')).is_file()),None)
        if src is None:raise FileNotFoundError(name+'.lean')
        for line in re.findall(r'^(?:(?:public|private) )?import[ \t]+([^\n]+)',src.read_text(),re.M):
            for module in line.split('--',1)[0].split():
                if module!='Mathlib' and not module.startswith(('Mathlib.','Lean.','Std.','Init.')):visit(module)
        order[name]=src
    for name in names:visit(name)
    return order
if __name__=='__main__':
    print('\n'.join(source_order(sys.argv[1:],[Path.cwd()])))
