#!/usr/bin/env python3
"""Build summary tables and SVG figures using only Python 3."""
import csv
from pathlib import Path
from statistics import mean, median, quantiles, stdev
from html import escape

root = Path(__file__).resolve().parent
results, plots = root / 'results', root / 'plots'
plots.mkdir(exist_ok=True)


def stats(series):
    q1, _, q3 = quantiles(series, n=4, method='inclusive')
    return (min(series), q1, median(series), q3, max(series), q3 - q1,
            100 * stdev(series) / mean(series))


def table(name, header, rows):
    with (results / name).open('w', newline='') as file:
        writer = csv.writer(file)
        writer.writerow(header.split())
        for row in rows:
            writer.writerow([round(x, 7) if isinstance(x, float) else x for x in row])
            print(' '.join(f'{x:.5f}' if isinstance(x, float) else str(x) for x in row))


def pairs():
    data, summary, effects = {}, [], []
    for path in sorted(results.glob('*-vs-*.csv')):
        a, b = path.stem.split('-vs-')
        values = {a: [], b: []}
        with path.open() as file:
            for r in csv.DictReader(file):
                values[r['version']].append(float(r['seconds']))
        data[a, b] = values
        for v, series in values.items():
            summary.append([path.stem, v, len(series), *stats(series)])
        ratios = [x / y for x, y in zip(values[a], values[b])]
        effects.append([a, b, median(values[a]) / median(values[b]), median(ratios),
                        sum(x > 1 for x in ratios), len(ratios)])
    table('summary.csv', 'experiment version runs min_s q1_s median_s q3_s max_s iqr_s cv_pct', summary)
    table('effects.csv', 'A B ratio_of_medians median_of_pair_ratios B_faster pairs', effects)
    return data


def text(x, y, label, size=16, anchor='start', color='#172b40', bold=False):
    return (f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" '
            f'text-anchor="{anchor}" font-weight="{700 if bold else 400}">{escape(str(label))}</text>')


def line(x1, y1, x2, y2, color='#cdd9e3', width=1):
    return (f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" '
            f'stroke="{color}" stroke-width="{width}"/>')


def save(filename, title, height, parts):
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 {height}" '
           f'width="960" height="{height}" font-family="DejaVu Sans, sans-serif">\n'
           f'<title>{escape(title)}</title>\n<rect width="100%" height="100%" fill="#fff"/>\n')
    svg += text(30, 40, title, 23, bold=True) + '\n' + '\n'.join(parts) + '\n</svg>\n'
    (plots / filename).write_text(svg, encoding='utf-8')


def distribution(series):
    low, q1, mid, q3, high, iqr, cv = stats(series)
    pad = max((high - low) * 0.1, 0.001)
    lo, hi = low - pad, high + pad
    def x(t):
        return round(75 + (t - lo) * 810 / (hi - lo), 2)
    parts = [text(30, 73, f'2048 × 2048, 200 шагов, {len(series)} запусков. Время в секундах.', 16)]
    for i in range(6):
        t = lo + i * (hi - lo) / 5
        parts += [line(x(t), 96, x(t), 248), text(x(t), 274, f'{t:.2f}', 15, 'middle')]
    parts += [line(x(low), 136, x(high), 136, '#235b89', 2),
              line(x(low), 124, x(low), 148, '#235b89', 2), line(x(high), 124, x(high), 148, '#235b89', 2),
              f'<rect x="{x(q1)}" y="108" width="{x(q3)-x(q1)}" height="56" fill="#bce6ed" stroke="#236e81"/>',
              line(x(mid), 104, x(mid), 168, '#ae3e10', 4)]
    placed = []
    for value in sorted(series):
        xpos, y = x(value), 232
        while any(abs(xpos - a) < 15 and y == b for a, b in placed):
            y -= 15
        placed.append((xpos, y))
        parts.append(f'<circle cx="{xpos}" cy="{y}" r="6.4" fill="#235b89"><title>{value:.6f} с</title></circle>')
    parts += [text(30, 311, f'Медиана {mid:.3f} с     ·     IQR {iqr:.3f} с     ·     CV {cv:.2f} %', 18, bold=True),
              text(30, 343, 'Усы — минимум и максимум, прямоугольник — от Q1 до Q3, точки — отдельные запуски.', 15)]
    save('baseline.svg', 'Распределение времени исправленной версии', 370, parts)


def comparison(labels):
    values = []
    with (results / 'effects.csv').open() as f:
        pairs = {(r['A'], r['B']): r for r in csv.DictReader(f)}
    for a, b, label in labels:
        row = pairs[a, b]
        values.append((label, float(row['ratio_of_medians']), row['B_faster'], row['pairs']))
    maximum = max(1.15, max(x[1] for x in values) * 1.06)
    def x(r):
        return 360 + 420 * r / maximum
    bottom = 107 + 53 * len(values)
    parts = [text(30, 72, 'Время до / после. Правее линии 1× — ускорение. Справа — число более быстрых запусков.', 16),
             text(916, 103, 'После быстрее', 14, 'end')]
    for i, (label, ratio, wins, count) in enumerate(values):
        y = 127 + 53 * i
        color = '#086e7a' if ratio > 1 else '#b64d21'
        parts += [text(30, y+6, label, 16),
                  f'<rect x="360" y="{y-14}" width="{x(ratio)-360:.2f}" height="28" rx="3" fill="{color}"/>',
                  text(x(ratio) + 7, y + 6, f'{ratio:.2f}×', 16, color=color, bold=True),
                  text(915, y+6, f'{wins} / {count}', 16, 'end')]
    parts += [line(x(1), 98, x(1), bottom, '#384a5a', 2), text(x(1), bottom + 21, '1×', 15, 'middle')]
    save('effects.svg', 'Парные сравнения на одном ядре', bottom + 40, parts)


def direct(series):
    before, after = series['baseline'], series['swap']
    scale = 2 * (int(max(before + after) / 2) + 1)
    def y(t):
        return round(365 - t * 260 / scale, 2)
    parts = [text(30, 75, 'Время, с', 16), text(240, 75, '●  baseline', 16, color='#235b89', bold=True),
             text(438, 75, '●  swap', 16, color='#086e7a', bold=True),
             text(912, 75, '2048 × 2048, 200 шагов', 16, 'end')]
    for value in range(0, scale + 1, 2):
        parts += [line(74, y(value), 915, y(value)), text(61, y(value)+5, value, 14, 'end')]
    for i in range(len(before)):
        x = 100 + 790 * i / (len(before) - 1)
        parts.append(text(x, 392, str(i+1), 15, 'middle'))
    for times, color in [(before, '#235b89'), (after, '#086e7a')]:
        xy = [(100 + 790 * i / (len(times) - 1), y(t)) for i, t in enumerate(times)]
        points = ' '.join(f'{x:.2f},{v}' for x, v in xy)
        parts.append(f'<polyline points="{points}" stroke="{color}" stroke-width="3" fill="none"/>')
        for (x, v), t in zip(xy, times):
            parts.append(f'<circle cx="{x:.2f}" cy="{v}" r="5" fill="{color}"><title>{t:.4f} с</title></circle>')
    parts += [text(495, 420, 'Номер пары', 15, 'middle'),
              text(30, 459, f'Медианы: {median(before):.3f} с → {median(after):.3f} с. Ускорение: {median(before)/median(after):.2f}×.', 19, bold=True)]
    save('final.svg', 'Исправленная и финальная версии', 485, parts)


if __name__ == '__main__':
    data = pairs()
    distribution(data['original', 'baseline']['baseline'])
    comparison([
        ('baseline', 'rows', 'Обход по строкам в step'),
        ('rows', 'alpha', 'Хранение коэффициентов'),
        ('alpha', 'stats', 'Статистика по строкам'),
        ('stats', 'swap', 'Обмен буферов'),
    ])
    direct(data['baseline', 'swap'])
