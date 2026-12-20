#!/usr/bin/env python3
"""Run from the assignment directory. Each pair uses consecutive AB, BA rounds."""
import csv
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

root = Path(__file__).resolve().parent
cpu = os.environ.get('CPU', '2')
os.environ['LC_ALL'] = 'C'


def build(version):
    src = root / 'versions' / version
    dst = root / 'results' / version
    dst.mkdir(parents=True, exist_ok=True)
    with (dst / 'check.txt').open('w') as log:
        subprocess.run(['make', '-B'], cwd=src, stdout=log, stderr=subprocess.STDOUT, check=True)
        status = subprocess.run(['taskset', '-c', cpu, 'make', 'check'], cwd=src,
                                stdout=log, stderr=subprocess.STDOUT).returncode
    text = (dst / 'check.txt').read_text()
    print(text, flush=True)
    if version == 'original':
        if status != 2 or text.count('FAIL:') != 2 or 'total_heat' not in text:
            raise SystemExit('Expected both reference checks to fail for the original.')
    elif status:
        raise SystemExit(f'{version}: make check failed')
    for name in ('512x100.txt', '2048x200.txt'):
        shutil.copyfile(src / 'build' / name, dst / name)


def measure(first, second, rounds):
    if rounds < 2 or rounds % 2:
        raise SystemExit('Use an even number of rounds.')
    path = root / 'results' / f'{first}-vs-{second}.csv'
    with path.open('w', newline='') as f:
        writer = csv.writer(f)
        writer.writerow(['round', 'position', 'version', 'cpu', 'n', 'steps', 'seed', 'seconds'])
        for r in range(1, rounds + 1):
            order = (first, second) if r % 2 else (second, first)
            for position, v in enumerate(order, 1):
                src = root / 'versions' / v
                cmd = ['taskset', '-c', cpu, './heat', '--n', '2048', '--steps', '200']
                start = time.perf_counter_ns()
                subprocess.run(cmd, cwd=src, stdout=subprocess.DEVNULL, check=True)
                elapsed = (time.perf_counter_ns() - start) / 1e9
                writer.writerow([r, position, v, cpu, 2048, 200, 12345, f'{elapsed:.9f}'])
                f.flush()
                print(f'{r}/{rounds} {v}: {elapsed:.4f} s', flush=True)
                time.sleep(0.3)


if __name__ == '__main__':
    if len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    elif len(sys.argv) == 5 and sys.argv[1] == 'pair':
        measure(sys.argv[2], sys.argv[3], int(sys.argv[4]))
    else:
        raise SystemExit('measure.py build VERSION | pair A B ROUNDS')
