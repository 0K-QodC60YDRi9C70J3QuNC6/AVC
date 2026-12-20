import csv
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

with open('results/flags.csv', newline='') as src:
    rows = list(csv.DictReader(src))
labels = [r['flags'].replace(' ', '\n') for r in rows]
medians = [float(r['median_ns']) for r in rows]
fig, ax = plt.subplots(figsize=(9, 4.8))
fig.subplots_adjust(left=.11, right=.97, bottom=.22, top=.79)
fig.text(.075, .90, 'Сложение двух массивов int32_t', size=17, weight='bold', color='#19334a')
fig.text(.075, .84, 'Миллион элементов. Столбец — медиана, точки — пять отдельных замеров.', size=10)
ax.bar(labels, medians, color='#a9d9dc', width=.62)
for i, row in enumerate(rows):
    samples = [float(row[f'ns{j}']) for j in range(1, 6)]
    ax.scatter([i + .07*j for j in range(-2, 3)], samples, color='#205476', s=20, zorder=3)
    ax.annotate(f'{medians[i]:.3f}'.replace('.', ','), (i, max(samples)), xytext=(0, 9),
                textcoords='offset points', ha='center', weight='bold', color='#19334a')
ax.set_ylim(0, ax.get_ylim()[1] * 1.12)
ax.set_xlabel('Флаги GCC', labelpad=8)
ax.set_ylabel('Время, нс на элемент')
ax.spines[['top','right']].set_visible(False)
ax.set_axisbelow(True)
ax.grid(axis='y', color='#dce5eb')
fig.savefig('results/flags.png', dpi=160, metadata={'Software':'matplotlib'})
