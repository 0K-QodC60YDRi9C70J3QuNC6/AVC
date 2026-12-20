"""Keep the executed loops and compiler choices, not startup code, paths or profiles."""
from pathlib import Path
import re
import subprocess

build = Path('build')
out = Path('asm')
out.mkdir(exist_ok=True)


def functions(file):
    text = (build / (file+'.s')).read_text()
    found = {}
    for match in re.finditer(r'^([\w.$]+):\n(.*?)^\s*\.size\s+\1,', text, re.M | re.S):
        symbol, body = match.groups()
        name = subprocess.check_output(['c++filt',symbol],text=True).strip()
        lines = [s for s in body.splitlines() if not s.strip().startswith(('.cfi_', '.p2align', '.ident', '.file', '.loc', '.string', '#'))]
        found[name] = f'# {name}\n{symbol}:\n'+'\n'.join(lines)+'\n'
    return found


def take(items,names):
    return '\n'.join(items[name] for name in names)


a = functions('branches')
(out/'threshold.s').write_text(take(a,['threshold_if','threshold_ternary','threshold_mul','threshold_all']))
(out/'small.s').write_text(take(a,[op+'_'+kind for op in ('diff','relu','max') for kind in ('if','ternary','mask')]
                                + ['guard_if','guard_goto','guard_safe']))
(out/'techniques.s').write_text(take(a,['ascii_compare','ascii_table','order_if','order_split',
                                      'increment_if','increment_arith','increment_cmov',
                                      'zero_if','zero_arith','zero_cmov']))
search=functions('search')
loops=[body for name,body in search.items() if any(key in name for key in
       ('classic<false>', 'fixed_search<false, false>', 'fixed_search<true, false>', 'eytzinger<false>'))]
if len(loops)!=4:
    raise ValueError(list(search))
(out/'search.s').write_text('\n'.join(loops))

e = functions('dispatch')
cpp = next(name for name in e if 'by_template<' in name)
(out/'dispatch.s').write_text(take(e,['by_switch','by_pointer','direct','inlined','by_virtual','by_final',cpp]))
parts=[]
for name in ('dispatch','aligned','lto','good','bad'):
    dump=(build/(name+'.dump')).read_text()
    parts.append('\n'+name+':')
    for symbol in ('rare_error','main','op0','op1','by_pointer','direct','hot_path','hot_path.cold'):
        match = re.search(r'^([\da-f]+) <'+re.escape(symbol)+r'>:',dump,re.M)
        if match: parts.append(f'{int(match[1],16):#06x} {symbol}')
    for symbol in (['rare_error','op1'] if name=='dispatch' else ['op1'] if name=='aligned' else ['by_virtual'] if name=='lto' else []):
        parts.append(re.search(r'^[\da-f]+ <'+symbol+r'>:.*?\n\n',dump,re.S | re.M)[0].rstrip())
(out/'layout.txt').write_text('\n'.join(parts).strip()+'\n')
for name in ('dispatch','good','bad'):
    p = functions(name)
    (out/('pgo-'+name+'.s')).write_text(take(p,['hot_path']))
