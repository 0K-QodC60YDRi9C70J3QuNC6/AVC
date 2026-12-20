"""Reproduce the compiler lab. Only short, address-free extracts go into results/."""
import csv
import os
from pathlib import Path
import re
import shlex
import signal
import statistics
import subprocess as sp
import sys

B = Path('build')
R = Path('results')
A = Path('asm')
CPU = os.environ['CPU']
GCC = 'gcc -std=c17'
UB = '-g -fsanitize=undefined -fno-sanitize-recover=all'
AS = '-g -fno-omit-frame-pointer -fsanitize=address'
VG = 'valgrind --error-exitcode=97'


def run(command, *, expect=True, env=None, timeout=45):
    args = shlex.split(command)
    proc = sp.run(args, text=True, errors='replace', stdout=sp.PIPE, stderr=sp.PIPE,
                  env={**os.environ, **(env or {})}, timeout=timeout)
    if expect and proc.returncode:
        raise RuntimeError(f'{command}: {proc.returncode}\n{proc.stderr[:1800]}')
    return proc


def compile_src(source, binary, flags, cc=GCC):
    run(f'{cc} {flags} {source} -o build/{binary}')


def listing(source, flags, names, cc=GCC):
    full = run(f'{cc} {flags} -S -masm=intel {source} -o -').stdout
    parts = [f'# {cc} {flags} {source}']
    for name in names.split():
        matched = re.search(r'^'+re.escape(name)+r':.*?^\s*\.size\s+'+re.escape(name)+',', full, re.M | re.S)
        if not matched:
            raise ValueError(f'No function {name} in {source}')
        for line in matched[0].splitlines():
            if not line.strip() or line.strip().startswith(('.cfi', '.size', '.p2align', '.LFB', '.LFE', '#')):
                continue
            parts.append(line.split('#')[0].rstrip())
    return '\n'.join(parts)+'\n'


def table(name, header, rows):
    with (R/name).open('w',newline='') as f:
        out = csv.writer(f)
        out.writerow(header.split())
        out.writerows(rows)
    for row in rows:
        print(*row, flush=True)


def status(proc):
    code = proc.returncode
    return signal.Signals(-code).name if code < 0 else str(code)


def clean(line):
    line = line.strip().replace(str(Path.cwd())+'/', '')
    line = re.sub(r'==\d+==\s*|\s*\(pid=\d+\)', '', line)
    line = re.sub(r'0x[\da-fA-F]+', '<addr>', line)
    line = re.sub(r'\s+(?:on address|at) <addr>.*$', '', line)
    return line.strip()


def short(proc):
    # Keep the diagnostic, access width, object size and summary; discard stack traces.
    keys = ('ERROR: AddressSanitizer:', 'WARNING: MemorySanitizer:', 'ERROR: LeakSanitizer:',
            'WARNING: ThreadSanitizer:', 'SUMMARY:', 'READ of size', 'WRITE of size',
            'Direct leak of', 'Invalid read', 'Invalid write', 'Conditional jump',
            'Syscall param', 'definitely lost:', 'Possible data race', 'ERROR SUMMARY:',
            'This conflicts with a previous', 'ASan runtime does not come first',
            'ASan shadow', 'FATAL:', 'ThreadSanitizer: reported', 'AddressSanitizer:DEADLYSIGNAL')
    kept=[]
    for raw in proc.stderr.splitlines():
        s=clean(raw)
        if (s.startswith(keys) or 'runtime error:' in s or 'byte region' in s or
            'of size 400' in s or 'block of size' in s or '<== Memory access' in s or
            re.match(r'(?:Previous )?(?:[Rr]ead|[Ww]rite) of size',s) or
            re.search(r'Location is global',s) or re.search(r'\b(?:at|by) <addr>: .*\((?:[a-z]+\.c(?:pp)?):\d+\)',s)):
            if s not in kept: kept.append(s)
    return '\n'.join(kept) or ('no diagnostic' if not proc.stderr else 'no matching diagnostic')


def ub_cases():
    rows=[]
    excerpts=[]
    for name,fn in [('overflow','f'),('negative','g'),('width','h'),('null','read_first'),
                    ('bounds','contains'),('alias','foo'),('local','read_local')]:
        source=f'ub/{name}.c'
        row=[name]
        for opt in ('-O0','-O2'):
            compile_src(source,'case',opt)
            p=run('build/case',expect=False)
            row.append(p.stdout.strip() or status(p))
            excerpts.append(listing(source,opt,fn+(' main' if opt=='-O2' else '')))
        for opt in ('-O1','-O2'):
            compile_src(source,'case',f'{opt} {UB}')
            p=run('build/case',expect=False)
            row.append(short(p) if p.stderr else f'no diagnostic; {p.stdout.strip() or status(p)}')
        rows.append(row)
    compile_src('ub/negative.c','neg20',f'-x c++ -O2 {UB}', 'g++ -std=c++20')
    p=run('build/neg20')
    rows.append(['negative C++20','',p.stdout.strip(),'',short(p)])
    table('ub.csv','case O0 O2 UBSan_O1 UBSan_O2',rows)
    (A/'ub.s').write_text('\n'.join(excerpts))


def diagnostics():
    blocks=[]
    def record(label,cmd,env=None):
        p=run(cmd,env=env,expect=False,timeout=30)
        entry=f'[{label}] exit={status(p)}\n{short(p)}'
        print(entry,flush=True)
        blocks.append(entry)
        if 'no matching diagnostic' in entry:
            print('Unclassified output:',clean(p.stderr.splitlines()[0]))
        return p
    for name,opt in [('heap','-O0'),('heap','-O1'),('stack','-O1'),('stack','-O0'),('global','-O1'),
                     ('uaf','-O1'),('leak','-O1'),('leak','-O0'),('uninit','-O0')]:
        exe=name+opt
        compile_src(f'memory/{name}.c',exe,f'{opt} {AS}')
        record(f'ASan {name} {opt}',f'build/{exe}',{'ASAN_OPTIONS':'detect_leaks=1'})
    compile_src('memory/uar.c','uar-asan',f'-O0 {AS} -fsanitize-address-use-after-return=always','clang')
    record('ASan uar','build/uar-asan',{'ASAN_OPTIONS':'detect_stack_use_after_return=1'})
    compile_src('memory/uninit.c','msan','-O1 -g -fsanitize=memory -fPIE -pie','clang')
    record('MSan uninit -O1','build/msan')
    compile_src('memory/uninit.c','msan-O0','-O0 -g -fsanitize=memory -fPIE -pie','clang')
    record('MSan uninit -O0','build/msan-O0')
    compile_src('memory/race.cpp','tsan','-O1 -g -pthread -fsanitize=thread','clang++ -std=c++17')
    record('TSan race','build/tsan',{'TSAN_OPTIONS':'halt_on_error=1'})
    for name,opt in [('heap','-O0'),('stack','-O1'),('stack','-O0'),('global','-O1'),('uaf','-O1'),
                     ('uar','-O0'),('leak','-O0'),('uninit','-O0')]:
        compile_src(f'memory/{name}.c',name,opt+' -g','clang' if name=='uar' else GCC)
        record('Memcheck '+name+' '+opt, f'{VG} --leak-check=full build/{name}')
    compile_src('memory/race.cpp','race','-O1 -g -pthread','g++ -std=c++17')
    record('Helgrind race',f'{VG} --tool=helgrind build/race')
    record('Memcheck + ASan',f'{VG} build/heap-O0')
    for name,libflags,appflags in [('plain','',''),('mixed','',AS),('both',AS,AS)]:
        dest=B/name
        dest.mkdir(exist_ok=True)
        run(f'{GCC} -O0 -shared -fPIC -g {libflags} memory/lib.c -o {dest}/libfoo.so')
        run(f'{GCC} -O0 -g {appflags} memory/main.c -L{dest} -lfoo -Wl,-rpath,$ORIGIN -o {dest}/main')
        if name=='plain': record('Memcheck library',f'{VG} {dest}/main')
        else: record('ASan library '+name,f'{dest}/main')
    (R/'diagnostics.txt').write_text('\n\n'.join(blocks)+'\n')
    (A/'memory.s').write_text('\n'.join(listing('memory/'+name+'.c',opt,'main') for name,opt in [('heap','-O0'),('heap','-O1'),('stack','-O1'),('leak','-O1')]) + listing('memory/uninit.c','-O1 -fsanitize=memory','main','clang'))


def timing():
    flags_rows, excerpts = [], []
    for flags in ('-O0', '-O1', '-O2', '-O3', '-O3 -march=native'):
        compile_src('optbench.c', 'opt', flags)
        text = run('size -A build/opt').stdout
        size = int(re.search(r'^\.text\s+(\d+)', text, re.M)[1])
        body = listing('optbench.c', flags, 'add_arrays')
        # Detect packed integer additions in the kernel, not SIMD used by printf or the timer.
        vector = sorted(set(re.findall(r'\bv?paddd\s+([xyz]mm)', body)))
        excerpts.append(body)
        sink, *raw, med = run(f'taskset -c {CPU} build/opt').stdout.strip().split(',')
        if len(raw) != 5 or statistics.median(map(float, raw)) != float(med):
            raise RuntimeError('Bad timing series')
        flags_rows.append([flags, size, '/'.join(vector) or 'scalar', sink, *raw, med])
    table('flags.csv', 'flags text_bytes packed sink ns1 ns2 ns3 ns4 ns5 median_ns', flags_rows)
    (A/'flags.s').write_text('\n'.join(excerpts))

    options = {'plain': '', 'ASan': '-fsanitize=address', 'UBSan': '-fsanitize=undefined'}
    for name, extra in options.items():
        compile_src('overhead.c', name+'-time', '-O2 -g -fno-omit-frame-pointer '+extra)
    cmds = {name: f'build/{name}-time' for name in options}
    cmds['Memcheck'] = f'{VG} --quiet build/plain-time'
    times = {name: [] for name in cmds}
    for i in range(5):
        order = list(cmds)
        for name in order[i % len(order):] + order[:i % len(order)]:
            output = run(f'taskset -c {CPU} {cmds[name]}', timeout=90).stdout
            elapsed, check = output.strip().split(',')
            if int(check) != 49995000 * 10001:
                raise RuntimeError('Wrong sum: '+name)
            times[name].append(float(elapsed))
    base = statistics.median(times['plain'])
    rows = [[name, *t, statistics.median(t), round(statistics.median(t)/base, 4)]
            for name, t in times.items()]
    table('overhead.csv', 'tool ms1 ms2 ms3 ms4 ms5 median_ms slowdown', rows)


def aliasing():
    rows, reports, code = [], [], []
    for level in ('-O2', '-O2 -fno-strict-aliasing', '-O3'):
        for restricted in (False, True):
            flags = level + (' -DRESTRICT' if restricted else '')
            compile_src('alias.c', 'alias', flags)
            p = run('build/alias', expect=not restricted)
            result = p.stdout.strip() or status(p)
            info = run(f'{GCC} {flags} -fopt-info-vec-all alias.c -c -o build/alias.o').stderr
            # GCC also reports the loops inlined into main, under the same source lines.
            details = []
            for line in info.splitlines():
                if 'optimized:' in line or "missed: couldn't vectorize loop" in line:
                    details.append(line)
                if re.match(r'alias.c:14:\d+: note: vectorized', line):
                    break
            reports.append(flags + '\n' + '\n'.join(details))
            body = listing('alias.c', flags, 'add_arrays twice' + (' main' if level == '-O2' else ''))
            if level == '-O2':
                full = run(f'{GCC} {flags} -S -masm=intel alias.c -o -').stdout
                body += '\n'.join(re.findall(r'^\.LC\d+:\n(?:\s*\.long\s+-?\d+\n)+', full, re.M))
            if restricted and p.returncode == 1:
                raise RuntimeError('Disjoint arrays failed before the overlap experiment')
            if p.returncode != 0 and not p.stdout:
                result = 'exit: ' + status(p) if p.returncode > 0 else status(p)
            rows.append([level, restricted, 'paddd' in body.split('twice:')[0], result])
            if level != '-O2 -fno-strict-aliasing':
                code.append(body)
    table('alias.csv', 'flags restrict packed_add overlap', rows)
    (R/'vectorization.txt').write_text('\n\n'.join(reports)+'\n')
    (A/'alias.s').write_text('\n'.join(code))


def contracts():
    cpp = 'g++ -std=c++23'
    code = [listing('contracts/half.cpp', '-O2', 'plain half main', cpp),
            listing('contracts/switch.c', '-O2', 'checked unchecked'),
            listing('contracts/aligned.c', '-O2', 'store promised')]
    (A/'contracts.s').write_text('\n'.join(code))
    rows = []
    def observe(name, cmd):
        p = run(cmd, expect=False)
        rows.append(f'[{name}] exit={status(p)}\n'+(p.stdout.strip() or short(p)))

    compile_src('contracts/half.cpp', 'half', '-O2 -Werror=attributes', cpp)
    observe('plain only', 'build/half plain')
    observe('assume', 'build/half')
    compile_src('contracts/switch.c', 'switch', '-O2')
    observe('switch', 'build/switch')
    compile_src('contracts/switch.c', 'switch-ub', '-O2 '+UB)
    observe('switch UBSan', 'build/switch-ub')
    for cc in ('gcc', 'clang'):
        compile_src('contracts/aligned.c', 'aligned',
                    '-O1 -g -fsanitize=alignment -fno-sanitize-recover=all', cc+' -std=c17')
        for offset, arg in ((1, ''), (4, ' four')):
            observe(f'{cc} offset={offset}', 'build/aligned'+arg)
    print('\n'.join(rows), flush=True)
    (R/'contracts.txt').write_text('\n\n'.join(rows)+'\n')


def assembly():
    snippets = []
    for cc in (GCC, 'clang -std=c17'):
        names = 'plain_pair volatile_pair without_memory with_memory'
        if cc == GCC:
            names = ('plain_sum asm_sum intrinsic_sum plain_const asm_const intrinsic_const '
                     'empty dependent ' + names)
        snippets.append(listing('inline.c', '-O2', names, cc))
    (A/'inline.s').write_text('\n'.join(snippets))
    compile_src('inline.c', 'inline', '-O2')
    lines = run(f'taskset -c {CPU} build/inline').stdout.splitlines()
    (R/'addition.txt').write_text('\n'.join(lines[:5])+'\n')
    rows = list(csv.reader(lines[5:]))
    table('cycles.csv', 'loop run ns asm_ticks intrinsic_ticks', rows)
    for method in ('empty','dependent'):
        samples = [row[2:] for row in rows if row[0] == method]
        print(method, 'median per iteration:',
              [statistics.median(map(int, series))/10_000_000 for series in zip(*samples)])


if __name__ == '__main__':
    groups = {'diagnostics': (ub_cases, diagnostics), 'timing': (timing,),
              'compiler': (aliasing, contracts, assembly)}
    for key in (sys.argv[1:] or groups.keys()):
        for job in groups[key]:
            job()
