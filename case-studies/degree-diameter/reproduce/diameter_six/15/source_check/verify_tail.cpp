#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <ctime>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>
constexpr int n=11113;
using Row=std::array<int,15>;

int main(int argc,char **argv) {
    if (argc!=2) throw std::runtime_error("usage: verify_tail TAIL.core.i32");
    std::vector<Row> rows(n);
    std::ifstream in(argv[1],std::ios::binary);
    in.read(reinterpret_cast<char*>(rows.data()),rows.size()*sizeof(Row));
    if(!in || in.peek()!=EOF) throw std::runtime_error("invalid tail data");
    std::vector<std::uint64_t> current(n),next(n);
    std::ofstream out("TAIL_RESIDUAL.i32",std::ios::binary);
    int miss_examples=0;
    long long missing_pairs=0;
    std::vector<char> deficient(n,0);
    for(int lo=0;lo<n;lo+=64) {
        std::fill(current.begin(),current.end(),0);
        int width=std::min(n-lo,64);
        std::uint64_t mask=0;
        for(int i=0;i<width;++i) {
            auto flag=uint64_t(1)<<i;
            current[lo+i]=flag;
            mask|=flag;
        }
        for(int depth=0;depth<6;++depth) {
            for(int u=0;u<n;++u) {
                auto flags=current[u];
                for(int v:rows[u]) flags|=current.at(v);
                next[u]=flags;
            }
            current.swap(next);
        }
        for(int u=0;u<n;++u) {
            auto missing=mask & ~current[u];
            missing_pairs+=std::popcount(missing);
            for(;missing;missing&=missing-1) {
                int root=lo+std::countr_zero(missing);
                deficient[root]=1;
                if(root<u) {
                    std::array<int32_t,2> pair={1417248+root,1417248+u};
                    out.write(reinterpret_cast<const char*>(pair.data()),sizeof(pair));
                }
                if(miss_examples<10) {
                    ++miss_examples;
                    std::cout<<"Tail-only miss "<<root<<' '<<u<<'\n';
                }
            }
        }
    }
    std::cout<<"Tail-induced checked "<<1LL*n*n<<" ordered pairs, missing "<<missing_pairs
             <<" deficient roots "<<std::count(deficient.begin(),deficient.end(),1)
             <<" CPU "<<double(std::clock())/CLOCKS_PER_SEC<<'\n';
}
