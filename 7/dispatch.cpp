#include "bench.hpp"
#include "transform.hpp"

using Handler=u32 (*)(u32);
#define HANDLER(i) extern "C" __attribute__((noinline,noclone)) u32 op##i(u32 x) { return x+(i+1); }
HANDLER(0) HANDLER(1) HANDLER(2) HANDLER(3)
HANDLER(4) HANDLER(5) HANDLER(6) HANDLER(7)
static Handler table[]={op0,op1,op2,op3,op4,op5,op6,op7};
struct Item { u32 x,tag; };

extern "C" __attribute__((noinline,cold)) void rare_error() {
    std::fputs("Invalid operation\n",stderr);
    std::abort();
}
extern "C" __attribute__((noinline,noclone)) u64 by_switch(const Item *a) {
    u64 s=0;
    for (u32 i=0;i<N;++i) {
        u32 x=a[i].x;
        switch (a[i].tag) {
            case 0: s+=op0(x); break;
            case 1: s+=op1(x); break;
            case 2: s+=op2(x); break;
            case 3: s+=op3(x); break;
            case 4: s+=op4(x); break;
            case 5: s+=op5(x); break;
            case 6: s+=op6(x); break;
            case 7: s+=op7(x); break;
            default: rare_error();
        }
    }
    return s;
}
extern "C" __attribute__((noinline,noclone)) u64 by_pointer(const Item *a) {
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=table[a[i].tag](a[i].x);
    return s;
}
extern "C" KEEP u64 direct(const Item *a) {
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=op0(a[i].x);
    return s;
}
extern "C" KEEP u64 inlined(const Item *a) {
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=a[i].x+1;
    return s;
}
extern "C" __attribute__((noinline)) u64 by_virtual(const Item *a) {
    const Transform &f=get_transform();
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=f(a[i].x);
    return s;
}
extern "C" KEEP u64 by_final(const Item *a) {
    Add f;
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=f(a[i].x);
    return s;
}
template<class F> KEEP u64 by_template(const Item *a, F f) {
    u64 s=0;
    for (u32 i=0;i<N;++i) s+=f(a[i].x);
    return s;
}
extern "C" u64 statically(const Item *a) {
    return by_template(a,[](u32 x){return x+1;});
}

// The PGO workload has both two-way and indirect decisions.
extern "C" __attribute__((noinline,noclone)) u64 hot_path(const Item *a) {
    u64 s=0;
    for (u32 i=0;i<N;++i) {
        const u32 x=a[i].x, tag=a[i].tag;
        if (tag>=8) rare_error();
        s += tag==0 ? x+1 : table[tag](x);
    }
    return s;
}
int main(int argc,char **argv) {
    if (argc!=4) return 2;
    int m=std::atoi(argv[1]), seq=std::atoi(argv[2]);
    bool sim=std::atoi(argv[3]);
    require(m>=0 && m<=7 && seq>=0 && seq<=4);
    std::vector<Item> a(N);
    Random rng;
    u64 expected=0;
    for (u32 i=0;i<N;++i) {
        u32 x=rng.next()%100000, r=rng.next(), tag=r%8;
        if (seq==0) tag=0;
        if (seq==1) tag=i%8;
        if (seq==3) tag=(r%10<9) ? 0 : 1+(r/10)%7;
        if (seq==4) tag=(r%10<9) ? 7 : (r/10)%7;
        a[i]={x,tag};
        expected+=x+1+((m==0 || m==1 || m==7) ? tag : 0);
    }
    u64 (*fn[])(const Item*)={by_switch,by_pointer,direct,inlined,by_virtual,by_final,statically,hot_path};
    auto call=fn[m];
    require(call(a.data())==expected);
    measure(sim,N,[&]{return call(a.data());});
}
