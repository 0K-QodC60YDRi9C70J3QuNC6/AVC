#include "bench.hpp"

// A: keep a data-dependent jump only in the first version.
extern "C" BRANCH u64 threshold_if(const int *a, u32 n, int p) {
    u64 s=0;
    for (u32 i=0;i<n;++i) if (a[i]<p) s+=a[i];
    return s;
}
extern "C" KEEP u64 threshold_ternary(const int *a, u32 n, int p) {
    u64 s=0;
    for (u32 i=0;i<n;++i) s += a[i]<p ? a[i] : 0;
    return s;
}
extern "C" KEEP u64 threshold_mul(const int *a, u32 n, int p) {
    u64 s=0;
    for (u32 i=0;i<n;++i) s += a[i]*(a[i]<p);
    return s;
}
extern "C" KEEP u64 threshold_all(const int *a, u32 n, int) {
    u64 s=0;
    for (u32 i=0;i<n;++i) s+=a[i];
    return s;
}

void threshold(int m, int order, u32 n, int p, bool sim) {
    std::vector<int> a(n);
    Random rng;
    u64 expected=0;
    for (int &x:a) {
        x=int(rng.next()%100);
        if (m==3 || x<p) expected+=x;
    }
    if (order) std::sort(a.begin(),a.end());
    using Fn=u64 (*)(const int*,u32,int);
    Fn fn[]={threshold_if,threshold_ternary,threshold_mul,threshold_all};
    require(fn[m](a.data(),n,p)==expected);
    u32 reps=N/n;
    measure(sim,u64(n)*reps,[&]{
        u64 sum=0;
        for (u32 j=0;j<reps;++j) sum+=fn[m](a.data(),n,p);
        return sum;
    });
}

// B: inputs are in [-10000,10000]. An empty compiler barrier keeps one arm distinct.
extern "C" BRANCH int diff_if(int x,int y) {
    if (x<y) { asm volatile("" : "+r"(x)); return y-x; }
    return x-y;
}
extern "C" KEEP int diff_ternary(int x,int y) { return x<y ? y-x : x-y; }
extern "C" KEEP int diff_mask(int x,int y) {
    int d=x-y, mask=-(d<0);
    return (d^mask)-mask;
}
extern "C" BRANCH int relu_if(int x,int) {
    if (x>=0) { asm volatile("" : "+r"(x)); return x; }
    return 0;
}
extern "C" KEEP int relu_ternary(int x,int) { return x>=0 ? x : 0; }
extern "C" KEEP int relu_mask(int x,int) { return x & -(x>=0); }
extern "C" BRANCH int max_if(int x,int y) {
    if (x>y) { asm volatile("" : "+r"(x)); return x; }
    return y;
}
extern "C" KEEP int max_ternary(int x,int y) { return x>y ? x : y; }
extern "C" KEEP int max_mask(int x,int y) { return y ^ ((x^y) & -(x>y)); }

struct Pair { int x,y; };
using Small = int (*)(int,int);
template<Small F> KEEP u64 calls(const Pair *a) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) sum+=F(a[i].x,a[i].y);
    return sum;
}
void small(int op,int m,int order,bool sim) {
    using Batch=u64 (*)(const Pair*);
    Batch fn[3][3]={{calls<diff_if>,calls<diff_ternary>,calls<diff_mask>},
                    {calls<relu_if>,calls<relu_ternary>,calls<relu_mask>},
                    {calls<max_if>,calls<max_ternary>,calls<max_mask>}};
    std::vector<Pair> a(N);
    Random rng;
    u64 expected=0;
    for (u32 i=0;i<N;++i) {
        int x=int(rng.next()%20001)-10000, y=int(rng.next()%20001)-10000;
        if (order) {
            bool pos=order==1 || (i%2==0);
            if (op==1) x=pos ? std::abs(x) : -std::max(1,std::abs(x));
            else {
                if (x==y) y=(x==10000 ? y-1 : y+1);
                if ((x<y)!=(op==0 ? pos : !pos)) std::swap(x,y);
            }
        }
        a[i]={x,y};
        expected+=op==0 ? std::abs(x-y) : op==1 ? std::max(0,x) : std::max(x,y);
    }
    Batch batch=fn[op][m];
    require(batch(a.data())==expected);
    measure(sim,N,[&]{return batch(a.data());});
}

extern "C" BRANCH void guard_if(int *p,int a,int*) {
    if (p && a>0) *p+=a;
}
extern "C" BRANCH void guard_goto(int *p,int a,int*) {
    if (!p) goto done;
    if (a<=0) goto done;
    *p+=a;
done: return;
}
extern "C" KEEP void guard_safe(int *p,int a,int *scratch) {
    bool ok=(p!=nullptr) & (a>0);
    int *dst=ok ? p : scratch;
    *dst+=a & -int(ok);
}
using Guard=void (*)(int*,int,int*);
template<Guard F> KEEP u64 guarded(const Pair *a) {
    int value=0, scratch=0;
    for (u32 i=0;i<N;++i) F(a[i].y ? &value : nullptr,a[i].x,&scratch);
    return u64(value)+scratch;
}
void guards(int m,bool sim) {
    u64 (*fn[])(const Pair*)={guarded<guard_if>,guarded<guard_goto>,guarded<guard_safe>};
    std::vector<Pair> a(N);
    Random rng;
    u64 expected=0;
    for (auto &e:a) {
        e={int(rng.next()%201)-100,int(rng.next()&1)};
        if (e.y && e.x>0) expected+=e.x;
    }
    require(fn[m](a.data())==expected);
    measure(sim,N,[&]{return fn[m](a.data());});
}

// C: the same buffer of orders is used for all methods. Scratch arrays are reused.
struct Order { u32 price, qty, buy; };
extern "C" KEEP u64 ascii_compare(const unsigned char *v,const unsigned char*) {
    u64 count=0;
    for (u32 i=0;i<N;++i) count+=v[i]>='a' && v[i]<='z';
    return count;
}
extern "C" KEEP u64 ascii_table(const unsigned char *v,const unsigned char *table) {
    u64 count=0;
    for (u32 i=0;i<N;++i) count+=table[v[i]];
    return count;
}
extern "C" BRANCH u64 order_if(const Order *v,Order*,Order*) {
    u64 bought=0,sold=0;
    for (u32 i=0;i<N;++i) {
        u64 cost=u64(v[i].price)*v[i].qty;
        if (v[i].buy) bought+=cost; else sold+=cost;
    }
    return bought+3*sold;
}
extern "C" KEEP u64 order_split(const Order *v,Order *buys,Order *sells) {
    u32 b=0,s=0;
    for (u32 i=0;i<N;++i) {
        if (v[i].buy) buys[b++]=v[i]; else sells[s++]=v[i];
    }
    u64 bought=0,sold=0;
    for (u32 i=0;i<b;++i) bought+=u64(buys[i].price)*buys[i].qty;
    for (u32 i=0;i<s;++i) sold+=u64(sells[i].price)*sells[i].qty;
    return bought+3*sold;
}
extern "C" KEEP u64 increment_if(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) { int x=v[i].x; if (v[i].y) ++x; sum+=x; }
    return sum;
}
extern "C" KEEP u64 increment_arith(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) sum+=v[i].x+v[i].y;
    return sum;
}
extern "C" KEEP u64 zero_if(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) { int x=v[i].x; if (v[i].y) x=0; sum+=x; }
    return sum;
}
extern "C" KEEP u64 zero_arith(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) sum+=v[i].x*(1-v[i].y);
    return sum;
}
// A fixed x86 control for the cases in which GCC did not choose cmov itself.
static inline int select_value(int x,int candidate,int flag) {
    asm("testl %2, %2; cmovnel %1, %0" : "+r"(x) : "r"(candidate), "r"(flag) : "cc");
    return x;
}
extern "C" KEEP u64 increment_cmov(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) sum+=select_value(v[i].x,v[i].x+1,v[i].y);
    return sum;
}
extern "C" KEEP u64 zero_cmov(const Pair *v) {
    u64 sum=0;
    for (u32 i=0;i<N;++i) sum+=select_value(v[i].x,0,v[i].y);
    return sum;
}
void tricks(int op,int m,int order,bool sim) {
    Random rng;
    if (op==0) {
        std::array<unsigned char,256> table{};
        for (int i='a';i<='z';++i) table[i]=1;
        std::vector<unsigned char> a(N);
        for (auto &v:a) v=order ? 'a'+rng.next()%26 : rng.next()%256;
        auto f=m ? ascii_table : ascii_compare;
        require(ascii_table(a.data(),table.data())==ascii_compare(a.data(),table.data()));
        measure(sim,N,[&]{return f(a.data(),table.data());});
    } else if (op==1) {
        std::vector<Order> a(N),b(N),s(N);
        for (auto &v:a) v={rng.next()%10000+1,rng.next()%100+1,rng.next()&1};
        if (order) std::partition(a.begin(),a.end(),[](Order v){return v.buy;});
        auto f=m ? order_split : order_if;
        require(order_if(a.data(),nullptr,nullptr)==order_split(a.data(),b.data(),s.data()));
        measure(sim,N,[&]{return f(a.data(),b.data(),s.data());});
    } else {
        std::vector<Pair> a(N);
        for (auto &v:a) v={int(rng.next()%10000),int(rng.next()&1)};
        u64 (*fn[2][3])(const Pair*)={{increment_if,increment_arith,increment_cmov},
                                       {zero_if,zero_arith,zero_cmov}};
        if (order) for (auto &v:a) v.y=1;
        require(fn[op-2][0](a.data())==fn[op-2][m](a.data()));
        measure(sim,N,[&]{return fn[op-2][m](a.data());});
    }
}
int main(int argc,char **argv) {
    if (argc!=7) return 2;
    int op=std::atoi(argv[2]),m=std::atoi(argv[3]),order=std::atoi(argv[4]),value=std::atoi(argv[5]);
    bool sim=std::atoi(argv[6]);
    if (op<0 || m<0 || order<0 || order>2) return 2;
    switch (*argv[1]) {
        case 'A': if (m>3 || (value!=1000 && value!=int(N))) return 2;
                  threshold(m,order,value,op,sim); break;
        case 'B': if (op>3 || m>2) return 2;
                  if (op==3) guards(m,sim); else small(op,m,order,sim); break;
        case 'C': if (op>3 || m>(op<2 ? 1 : 2)) return 2;
                  tricks(op,m,order,sim); break;
        default: return 2;
    }
}
