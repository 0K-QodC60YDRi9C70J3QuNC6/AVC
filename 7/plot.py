from pathlib import Path
import csv
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import MaxNLocator, FuncFormatter
from matplotlib.lines import Line2D
from matplotlib.patches import Patch

ink = '#183049'
colors = ['#BA4326', '#116581', '#008265', '#75639F']
plt.rcParams.update({'font.family': 'DejaVu Sans', 'font.size': 10, 'text.color': ink,
                     'axes.labelcolor': ink, 'axes.titlecolor': ink, 'axes.titleweight':'bold',
                     'xtick.color': ink, 'ytick.color': ink, 'axes.spines.top':False,
                     'axes.spines.right':False, 'axes.spines.left':False,
                     'axes.edgecolor':'#bcc8d3', 'axes.axisbelow': True,
                     'xtick.major.size': 3, 'ytick.major.size': 0})


def read(stem):
    with open('results/'+stem+'.csv') as f:
        return list(csv.DictReader(f))


def canvas(title, subtitle, height):
    fig=plt.figure(figsize=(12,height),facecolor='white')
    fig.text(.065,1-.43/height,title,fontsize=19,fontweight='bold')
    fig.text(.065,1-.77/height,subtitle,fontsize=11,color='#466179')
    return fig


def legend(fig,labels,bars=False):
    handles=[Patch(color=c) if bars else Line2D([],[],lw=2.4,color=c,marker='o',ms=4)
             for c in colors[:len(labels)]]
    fig.legend(handles,labels,loc='upper left',bbox_to_anchor=(.056,1-.88/fig.get_figheight()),
               ncol=len(labels),frameon=False,fontsize=10.5,columnspacing=2.2)


def style(ax, title):
    ax.set_title(title,loc='left',pad=9,fontsize=11)
    ax.grid(axis='y',color='#dce5eb',lw=.8)
    ax.set_ylim(bottom=0)
    ax.yaxis.set_major_locator(MaxNLocator(5))
    ax.yaxis.set_major_formatter(FuncFormatter(lambda v,_: f'{v:g}'.replace('.',',')))


def save(fig,stem):
    fig.savefig('plots/'+stem+'.png',dpi=160,metadata={'Software':'matplotlib'})
    plt.close(fig)


def threshold():
    rows=read('branch-time')
    fig=canvas('Порог P и время суммирования',
        'Медиана пяти замеров, нс на элемент. У панелей разные шкалы по вертикали.',8.0)
    legend(fig,['Условие if','Тернарный оператор','Умножение на 0 или 1','Без условия'])
    grid=fig.subplots(2,2)
    fig.subplots_adjust(left=.075,right=.968,top=.775,bottom=.10,wspace=.17,hspace=.43)
    for i,n in enumerate(('1000000','1000')):
        for j,order in enumerate(('random','sorted')):
            ax=grid[i,j]
            for method,color in zip(('if','ternary','multiply','all'),colors):
                subset=[r for r in rows if r['size']==n and r['order']==order and r['method']==method]
                ax.plot([int(r['P']) for r in subset],[float(r['median_ns']) for r in subset],
                        marker='o',ms=3.6,lw=1.8,color=color)
            style(ax,('1 000 000' if not i else '1 000')+' чисел, '+
                  ('случайный порядок' if not j else 'после сортировки'))
            ax.set_xticks(range(0,101,10))
            ax.set_xlim(-2,102)
            if i: ax.set_xlabel('Порог P')
    save(fig,'branch-time')


def small():
    rows=read('small-branches')
    fig=canvas('Как меняется цена условия',
        'Медиана пяти замеров, нс на вызов. Один миллион пар на каждый вариант.',5.45)
    legend(fig,['Условие if','Тернарный оператор','Маска'],True)
    axes=fig.subplots(1,3,sharey=True)
    fig.subplots_adjust(left=.065,right=.97,top=.675,bottom=.135,wspace=.10)
    for ax,func in zip(axes,('absdiff','relu','max')):
        for j,method in enumerate(('if','ternary','mask')):
            values=[float(next(r for r in rows if r['function']==func and r['method']==method
                               and r['data']==kind)['median_ns'])
                    for kind in ('random','constant','alternating')]
            ax.bar([i+(j-1)*.245 for i in range(3)],values,width=.22,color=colors[j])
        style(ax,func)
        ax.set_xticks(range(3),['Случайно','Постоянно','По очереди'],fontsize=9)
        ax.tick_params(axis='x',length=0,pad=10)
    axes[0].set_ylim(0, 1.10 * max(float(r['median_ns']) for r in rows if r['function']!='guard'))
    save(fig,'small-branches')


def search():
    rows=read('binary-search')
    fig=canvas('Поиск первой позиции не меньше ключа',
        'Миллион запросов на размер. Вертикальные шкалы линейные, размер массива показан по логарифмической шкале.',8.3)
    legend(fig,['Обычный поиск','Без ветвления','С предвыборкой','Эйтцингер'])
    grid=fig.add_gridspec(2,2,left=.075,right=.965,top=.785,bottom=.11,hspace=.48,wspace=.19,height_ratios=[1.55,1])
    axes=[fig.add_subplot(grid[0,:]),fig.add_subplot(grid[1,0]),fig.add_subplot(grid[1,1])]
    for j,method in enumerate(('classic','mask','prefetch','eytzinger')):
        subset=[r for r in rows if r['method']==method]
        n=[int(r['size']) for r in subset]
        series=([float(r['median_ns']) for r in subset],
                [float(r['comparisons_per_query']) for r in subset],
                [int(r['cg_Bcm'])/int(r['operations']) for r in subset])
        for i,(ax,values) in enumerate(zip(axes,series)):
            ax.plot(n,values,color=colors[j],linestyle='-' if not i else ['-','-','--',':'][j],
                    lw=2,marker=['o','s','^','D'][j],ms=4 if not i else 6-j,
                    markerfacecolor=colors[j] if not i else 'none')
    for i,(ax,title) in enumerate(zip(axes,['Время, нс на запрос','Сравнения ключей на запрос',
                                             'Условные промахи на запрос, модель Cachegrind'])):
        style(ax,title)
        ax.set_xscale('log',base=2)
        powers=list(range(10,25,1 if i==0 else 2))
        ax.set_xticks([2**p for p in powers],[f'$2^{{{p}}}$' for p in powers])
        ax.set_xlim(2**9.8,2**24.2)
        if i: ax.set_xlabel('Число элементов')
    fig.text(.075,.015,'Внизу близкие серии накладываются. Время измерено без симулятора.',fontsize=9,color='#466179')
    save(fig,'binary-search')

Path('plots').mkdir(exist_ok=True)
threshold()
small()
search()
