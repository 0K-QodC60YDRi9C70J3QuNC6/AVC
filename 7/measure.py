import csv
import os
from pathlib import Path
from statistics import median
import subprocess
import sys

cpu = os.environ.get('CPU', '2')
N = 1_000_000

def bench(program, args, simulate):
    cmd = ['taskset','-c',cpu]
    path = Path('build') / (program + '.cg')
    if simulate:
        cmd += ['valgrind','--quiet','--tool=cachegrind','--cache-sim=no','--branch-sim=yes',
                '--instr-at-start=no','--cachegrind-out-file='+str(path)]
    cmd += ['build/'+program, *map(str,args), str(int(simulate))]
    fields = subprocess.check_output(cmd, text=True).strip().split(',')
    if not simulate:
        return fields
    for line in path.read_text().splitlines():
        if line.startswith('events:'): events=line.split()[1:]
        if line.startswith('summary:'): summary=line.split()[1:]
    counters = dict(zip(events, map(int,summary)))
    return fields[0], [counters[e] for e in ('Bc','Bcm','Bi','Bim')]


def collect(title, columns, cases):
    with open('results/'+title+'.csv', 'w', newline='') as f:
        out = csv.writer(f)
        out.writerow(columns + ['operations','checksum',*[f'ns_{i}' for i in range(1,6)],
                  'median_ns','cg_Bc','cg_Bcm','cg_Bi','cg_Bim'])
        for desc, program, args, units, simulate in cases:
            *extra, checksum, t1,t2,t3,t4,t5 = bench(program, args, False)
            times = list(map(float, (t1,t2,t3,t4,t5)))
            counters = ['']*4
            if simulate:
                check, counters = bench(program, args, True)
                if check != checksum:
                    raise ValueError(f'{desc}: Cachegrind result differs')
            row = [*desc, *extra, units, checksum, *times, median(times), *counters]
            out.writerow(row)
            f.flush()
            print(*desc, 'median', median(times), 'Bcm', counters[1], 'Bim', counters[3], flush=True)


def search():
    for p in range(10,25):
        for m,name in enumerate(('classic','mask','prefetch','eytzinger')):
            yield [2**p,name], 'search', [2**p,m], N, True

if sys.argv[1] == 'D':
    collect('binary-search',['size','method','comparisons_per_query'], search())


def thresholds():
    for n in (N,1000):
        for order,label in enumerate(('random','sorted')):
            for p in range(0,101,5):
                for m,method in enumerate(('if','ternary','multiply','all')):
                    yield [n,label,p,method], 'branches', ['A',p,m,order,n], N, p in (0,50,100)


def small():
    for op,func in enumerate(('absdiff','relu','max','guard')):
        orders = ['mixed'] if op==3 else ['random','constant','alternating']
        names = ['if','goto','safe'] if op==3 else ['if','ternary','mask']
        for d,order in enumerate(orders):
            for m,method in enumerate(names):
                yield [func,order,method], 'branches', ['B',op,m,d,0], N, True


def tricks():
    for op,func in enumerate(('ascii','orders','increment','zero')):
        for d,order in enumerate(('random',('letters','grouped','true','true')[op])):
            for m,method in enumerate((('compare','table'),('if','split'),('if','arith','cmov'),('if','arith','cmov'))[op]):
                yield [func,order,method], 'branches', ['C',op,m,d,0], N, True

if sys.argv[1]=='ABC':
    collect('branch-time',['size','order','P','method'], thresholds())
    collect('small-branches',['function','data','method'], small())
    collect('techniques',['function','data','method'], tricks())


def dispatch():
    for seq,label in enumerate(('constant','cycle','random')):
        for m,method in enumerate(('switch','pointer','direct','inline')):
            yield [label,method,'default'], 'dispatch', [m,seq], N, True
        for m,method in enumerate(('switch','pointer','direct')):
            yield [label,method,'align64'], 'aligned', [m,seq], N, True
    for m,method in ((4,'virtual'),(5,'final'),(6,'template')):
        yield ['constant',method,'default'], 'dispatch', [m,0], N, True
    yield ['constant','virtual','lto'], 'lto', [4,0], N, True


def pgo():
    for target,method in (('dispatch','base'),('good','representative'),('bad','opposite')):
        yield ['90pct_op0',method],target,[7,3],N,True

if sys.argv[1]=='EF':
    collect('dispatch',['data','method','build'],dispatch())
    collect('pgo',['data','training'],pgo())
