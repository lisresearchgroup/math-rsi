#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <ctime>
#include <fstream>
#include <immintrin.h>
#include <iostream>
#include <vector>

constexpr int width=512, limit=12;
struct alignas(64) Tile {std::array<uint64_t,8> bits;};
using Row=std::array<int,limit>;
__m512i read(const Tile& t){return _mm512_load_si512(reinterpret_cast<const void*>(&t));}
void fill(Tile& t,__m512i m){_mm512_store_si512(reinterpret_cast<void*>(&t),m);}
int main(int argc,char** argv){
    assert(argc==5);
    int order=std::stoi(argv[2]),first=std::stoi(argv[3]),past=std::stoi(argv[4]);
    assert(order>0&&0<=first&&first<past&&past<=order);
    std::ifstream edges(argv[1]);assert(edges);
    std::vector<Row> rows(order);
    std::vector<int> degree(order);
    auto add=[&](int u,int v){
        assert(0<=u&&u<order&&0<=v&&v<order&&u!=v&&degree[u]<limit);
        auto end=rows[u].begin()+degree[u];
        assert(std::find(rows[u].begin(),end,v)==end);
        rows[u][degree[u]++]=v;
    };
    long long e=0;
    for(int u,v;edges>>u>>v;){add(u,v);add(v,u);++e;}
    assert(edges.eof());
    int minimum=*std::min_element(degree.begin(),degree.end()),maximum=*std::max_element(degree.begin(),degree.end());
    const auto wanted=[&](int used){
        Tile t{};
        for(int i=0;i<used;i++)t.bits[i/64]|=uint64_t(1)<<(i%64);
        return t;
    };
    std::vector<Tile> seen(order),next(order);
    int proof_source=-1,proof_target=-1;
    long long verified=0;
    auto missing_lane=[](__m512i mask,__m512i target){
        Tile absent;
        fill(absent,_mm512_xor_si512(mask,target));
        for(int i=0;i<8;i++)if(absent.bits[i])
            return 64*i+std::countr_zero(absent.bits[i]);
        return -1;
    };
    for(int start=first;start<past;start+=width){
        const int count=std::min(width,past-start);
        const auto target=read(wanted(count));
        std::fill(seen.begin(),seen.end(),Tile{});
        for(int lane=0;lane<count;lane++){
            int u=start+lane,b=lane/64;
            uint64_t m=uint64_t(1)<<(lane%64);
            seen[u].bits[b]|=m;
            for(int j=0;j<degree[u];j++){
                int v=rows[u][j];
                seen[v].bits[b]|=m;
                for(int k=0;k<degree[v];k++)seen[rows[v][k]].bits[b]|=m;
            }
        }
        for(int layer=3;layer<=6;layer++){
            for(int u=0;u<order;u++){
                __m512i m=read(seen[u]);
                for(int j=0;j<degree[u];j++)m=_mm512_or_si512(m,read(seen[rows[u][j]]));
                fill(next[u],m);
            }
            seen.swap(next);
            if(layer==5&&proof_source<0){
                for(int v=0;v<order;v++){
                    auto s=read(seen[v]);
                    if(_mm512_cmpneq_epi64_mask(s,target)){
                        proof_source=start+missing_lane(s,target);proof_target=v;break;
                    }
                }
            }
        }
        for(int v=0;v<order;v++){
            auto s=read(seen[v]);
            if(_mm512_cmpneq_epi64_mask(s,target)){
                const int u=start+missing_lane(s,target);
                std::cout<<"FAILED pair "<<u<<" "<<v<<" after ordered_closed_checked "<<verified<<"\n";
                return 2;
            }
        }
        verified+=1LL*count*order;
    }
    std::cout<<"PASS vertices "<<order<<" edges "<<e<<" min_degree "<<minimum<<" max_degree "<<maximum
             <<" roots ["<<first<<","<<past<<") ordered_closed_pairs "<<verified;
    if(first==0&&past==order)std::cout<<" distinct_unordered_pairs "<<1LL*order*(order-1)/2;
    std::cout<<" cpu "<<double(clock())/CLOCKS_PER_SEC<<"\n";
    if(proof_source>=0){
        std::vector<int> depth(order,-1),prev(order,-1),queue{proof_source};
        depth[proof_source]=0;
        for(size_t i=0;i<queue.size()&&depth[proof_target]<0;i++){
            int u=queue[i];
            for(int j=0;j<degree[u];j++){
                int v=rows[u][j];
                if(depth[v]>=0)continue;
                depth[v]=depth[u]+1;prev[v]=u;queue.push_back(v);
            }
        }
        assert(depth[proof_target]==6);
        std::vector<int> path;
        for(int u=proof_target;u>=0;u=prev[u])path.push_back(u);
        std::reverse(path.begin(),path.end());
        std::cout<<"exact_six "<<proof_source<<" "<<proof_target<<" path";
        for(int u:path)std::cout<<" "<<u;
        std::cout<<"\n";
    }
}
