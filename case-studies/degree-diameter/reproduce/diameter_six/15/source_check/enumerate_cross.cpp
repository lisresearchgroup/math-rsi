#include <algorithm>
#include <array>
#include <cstdint>
#include <ctime>
#include <fstream>
#include <iostream>
#include <tuple>
#include <vector>
constexpr int H=177156,B=2*H;
using Row=std::array<int,12>;
using Pair=std::array<int32_t,2>;
void require(bool v,const char *why) { if(!v) throw std::runtime_error(why); }

int main(){
    std::vector<Row> core(B);
    std::ifstream f("H11.core.i32",std::ios::binary);
    f.read(reinterpret_cast<char*>(core.data()),core.size()*sizeof(Row));
    require(f && f.peek()==EOF,"bad core binary");
    const std::array types{std::tuple{0,1,0}, std::tuple{0,2,1}, std::tuple{0,3,0},
                           std::tuple{1,2,1},std::tuple{1,3,1},std::tuple{2,3,0}};
    std::ofstream out("CROSS_RESIDUAL.i32",std::ios::binary);
    for(auto [left,right,color]: types){
        std::string label=std::to_string(left)+std::to_string(right);
        std::ifstream removed("CUT_"+label+".txt");
        require(bool(removed),"missing cut data");
        std::vector<uint8_t> cut(B),unavailable(B);
        std::vector<int> cutRoots;
        int raw;
        while(removed>>raw) {
            require(raw>=0 && raw<H,"not local");
            int x=raw+color*H;
            require(!cut[x],"duplicate cut data");
            cut[x]=1;
            cutRoots.push_back(x);
        }
        require(!cutRoots.empty(),"missing removed vertices");
        for(int t=(1-color)*H;t<(2-color)*H;++t)
            unavailable[t]=std::all_of(core[t].begin(),core[t].end(),[&](int u){return cut[u];});
        long long counts[3]{};
        auto emit=[&](int a,int t,int kind){
            ++counts[kind];
            const Pair x={left*B+a,right*B+t};
            const Pair y={left*B+t,right*B+a};
            out.write(reinterpret_cast<const char*>(x.data()),sizeof(x));
            out.write(reinterpret_cast<const char*>(y.data()),sizeof(y));
        };
        for(int a:cutRoots) {
            bool close_to_live=std::any_of(core[a].begin(),core[a].end(),[&](int t){return !unavailable[t];});
            for(int t1:core[a]) {
                // A length-one route can detour from a to any still-matched same-color
                // neighbor at distance two and return; this uses at most five core steps.
                if(!close_to_live) emit(a,t1,0);
                for(int a2:core[t1]) if(a2!=a && cut[a2]) {
                    for(int t2:core[a2]) if(t2!=t1) {
                        // A 3-step projected route can detour through a still-matched
                        // neighbor of either intervening opposite-color vertex.
                        if(unavailable[t1] && unavailable[t2]) emit(a,t2,1);
                        // A 5-step projected route has no slack. If all three
                        // vertices in the matching color are cut, retain both
                        // cross-block directions for actual literal-distance verification.
                        for(int a3:core[t2]) if(a3!=a2 && cut[a3])
                            for(int t3:core[a3]) if(t3!=t2) emit(a,t3,2);
                    }
                }
            }
        }
        std::cout<<label<<" cut roots "<<cutRoots.size()<<" residual length-1/3/5 per orientation "
                 <<counts[0]<<' '<<counts[1]<<' '<<counts[2]<<'\n';
    }
    require(bool(out),"residual write");
    std::cout<<"CPU "<<double(std::clock())/CLOCKS_PER_SEC<<'\n';
}
