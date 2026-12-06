#include "author_graph.hpp"

int main(int argc,char **argv) {
    require(argc==2,"usage: profile_structure author.txt");
    const auto g=read_author(argv[1]);
    constexpr long long arcs=2LL*10692016;
    std::vector<std::array<int,12>> core(B);
    int core_bad=0, extra_internal=0, unrelated=0;
    for(int v=0;v<B;++v) {
        int common=0, full[4]{};
        for(int i=0;i<g[v].degree;++i) {
            int w=g[v].adj[i];
            if(w>=B || (w<H)==(v<H)) continue;
            if(has(g[v+B],w+B) && has(g[v+2*B],w+2*B) && has(g[v+3*B],w+3*B)) {
                if(common<12) core[v][common]=w;
                ++common;
            }
        }
        if(common!=12) ++core_bad;
        for(int b=0;b<4;++b) {
            int u=b*B+v;
            for(int i=0;i<g[u].degree;++i) {
                int w=g[u].adj[i];
                if(w/B==b && ((w%B<H)!=(v<H))) ++full[b];
                if(w<C && w/B!=b && w%H!=v%H) ++unrelated;
            }
            extra_internal+=full[b]-common;
        }
    }
    std::cout<<"Literal "<<N<<" vertices "<<arcs/2<<" edges. Non-12 common core rows "
             <<core_bad<<", extra internal opposite arcs "<<extra_internal<<", extra non-coordinate cross arcs "
             <<unrelated<<'\n';
    if(core_bad) return 2;
    for(int v=0;v<B;++v) for(int w:core[v]) {
        require((v<H)!=(w<H),"core not bipartite");
        require(std::binary_search(core[w].begin(),core[w].end(),v),"core incidence not reciprocal");
    }
    write_binary("H11.core.i32",core);

    int odd_full=0, same_independent=0;
    for (int b=0;b<4;++b) for(int d=b+1;d<4;++d) {
        struct Pattern { int count=0; int left; int right; };
        std::array<Pattern,4> counts{{{0,0,0},{0,0,1},{0,1,0},{0,1,1}}};
        for(auto &pattern:counts) for(int x=0;x<H;++x)
            pattern.count+=has(g[b*B+pattern.left*H+x],d*B+pattern.right*H+x);
        auto same=counts[0].count>counts[3].count?counts[0]:counts[3];
        auto odd=counts[1].count>counts[2].count?counts[1]:counts[2];
        odd_full += odd.count==H;
        std::vector<unsigned char> cut(H);
        for(int x=0;x<H;++x)
            cut[x]=!has(g[b*B+same.left*H+x],d*B+same.right*H+x);
        int conflicts=0, maxcut=0, witness=-1;
        for (int x=0;x<H;++x) {
            int k=0;
            for(int a:core[(1-same.left)*H+x]) k+=cut[a%H];
            maxcut=std::max(maxcut,k);
            if(k>1) {
                ++conflicts;
                if(witness<0) witness=x;
            }
        }
        same_independent += !conflicts;
        std::cout<<"Block pair "<<b<<' '<<d<<" pattern counts";
        for(auto p:counts)std::cout<<' '<<p.count;
        std::cout<<"; strongest odd "<<odd.left<<odd.right<<" surplus cut count "<<H-same.count
                 <<" common-neighbor conflicts "<<conflicts<<" max cut-neighbors "<<maxcut<<" witness "<<witness<<'\n';
        std::ofstream cutfile("CUT_"+std::to_string(b)+std::to_string(d)+".txt");
        for(int x=0;x<H;++x) if(cut[x])cutfile<<x<<'\n';
    }
    int bad_anchor=0, max_tail_degree=0;
    std::array<std::uint64_t,256> types{};
    std::vector<std::array<int,15>> tail(T);
    for (int t=0;t<T;++t) {
        int u=C+t,types_here=0,degree=0;
        tail[t].fill(t);
        for(int i=0;i<g[u].degree;++i) {
            int v=g[u].adj[i];
            if (v<C) types_here|=1<<(v/H);
            else tail[t][degree++]=v-C;
        }
        ++types[types_here];
        bad_anchor+=types_here!=255;
        max_tail_degree=std::max(max_tail_degree,degree);
    }
    write_binary("TAIL.core.i32",tail);
    std::cout<<"Tail "<<T<<" missing one or more core colors "<<bad_anchor<<" induced max degree "<<max_tail_degree<<'\n';
    for(int i=0;i<256;++i) if(types[i]) std::cout<<"Tail color mask "<<i<<" count "<<types[i]<<'\n';
    std::cout<<"Complete odd matchings "<<odd_full<<" of 6; independently-cutable same matchings "
             <<same_independent<<" of 6; CPU "<<double(std::clock())/CLOCKS_PER_SEC<<"\n";
}
