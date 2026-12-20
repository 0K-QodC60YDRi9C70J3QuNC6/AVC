#include "bench.hpp"
#include <bit>

struct Node { u32 key, rank; };
static void fill_tree(Node *t, const u32 *a, u32 n, u32 i, u32 &rank) {
    if (i > n) return;
    fill_tree(t, a, n, i*2, rank);
    t[i] = {a[rank], rank};
    ++rank;
    fill_tree(t, a, n, i*2+1, rank);
}

// Count comparisons only in a separate, untimed instantiation.
template<bool Count>
BRANCH u32 classic(const u32 *a, u32 n, u32 key, u64 &steps) {
    u32 lo=0, hi=n;
    while (lo < hi) {
        if constexpr (Count) ++steps;
        u32 mid = lo + (hi-lo)/2;
        if (a[mid] < key) lo = mid+1; else hi = mid;
    }
    return lo;
}

template<bool Prefetch, bool Count>
KEEP u32 fixed_search(const u32 *a, u32 n, u32 key, u64 &steps) {
    // For a power of two the two new intervals have the same length.
    u32 base=0;
    for (u32 half=n/2; half; half/=2) {
        if constexpr (Count) ++steps;
        if constexpr (Prefetch) {
            if (half >= 2) {
                u32 left=base+half/2-1, right=left+half;
                if (right < n) { __builtin_prefetch(a+left); __builtin_prefetch(a+right); }
            }
        }
        base += half & (0u - u32(a[base+half-1] < key));
    }
    if constexpr (Count) ++steps;
    return base + (a[base] < key);
}

template<bool Count>
KEEP u32 eytzinger(const Node *tree, u32 n, u32 key, u64 &steps) {
    u32 i=1;
    while (i <= n) {
        if constexpr (Count) ++steps;
        // Eight consecutive descendants, three levels below the current node.
        if (i <= n/8) __builtin_prefetch(tree + 8*i);
        i = 2*i + (tree[i].key < key);
    }
    // Drop trailing right turns and the last left turn. Sentinel zero means end.
    i >>= std::countr_one(i) + 1;
    return tree[i].rank;
}

template<int Mode, bool Count>
KEEP u64 queries(const u32 *a, const Node *t, const u32 *keys, u32 n, u64 &steps) {
    u64 sum=0;
    for (u32 q=0; q<N; ++q) {
        u32 rank;
        if constexpr (Mode==0) rank=classic<Count>(a,n,keys[q],steps);
        if constexpr (Mode==1) rank=fixed_search<false,Count>(a,n,keys[q],steps);
        if constexpr (Mode==2) rank=fixed_search<true,Count>(a,n,keys[q],steps);
        if constexpr (Mode==3) rank=eytzinger<Count>(t,n,keys[q],steps);
        if constexpr (Count) require(rank == u32(std::lower_bound(a,a+n,keys[q])-a));
        sum += rank;
    }
    return sum;
}

int main(int argc, char **argv) {
    if (argc != 4) return 2;
    u32 n=std::strtoul(argv[1],nullptr,10);
    require(std::has_single_bit(n) && n>=1024 && n<=(1u<<24));
    int mode=std::atoi(argv[2]);
    bool sim=std::atoi(argv[3]);
    std::vector<u32> a(n), keys(N);
    for (u32 i=0; i<n; ++i) a[i]=2*i+2;
    Random rng;
    for (auto &v: keys) v=rng.next()%(2*n+4);
    keys[0]=0; keys[1]=2; keys[2]=2*n; keys[3]=2*n+1;
    std::vector<Node> tree;
    if (mode==3) {
        tree.resize(n+1); tree[0]={0,n}; u32 rank=0;
        fill_tree(tree.data(), a.data(), n, 1, rank);
    }
    using Fn=u64 (*)(const u32*,const Node*,const u32*,u32,u64&);
    Fn timed[]={queries<0,false>,queries<1,false>,queries<2,false>,queries<3,false>};
    Fn counted[]={queries<0,true>,queries<1,true>,queries<2,true>,queries<3,true>};
    require(mode>=0 && mode<4);
    u64 count=0;
    if (!sim) {
        u64 expected=counted[mode](a.data(),tree.data(),keys.data(),n,count);
        require(expected==timed[mode](a.data(),tree.data(),keys.data(),n,count));
        std::printf("%.7f,",double(count)/N);
    }
    measure(sim,N,[&]{return timed[mode](a.data(),tree.data(),keys.data(),n,count);});
}
