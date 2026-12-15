#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstring>
#include <ctime>
#include <fstream>
#include <immintrin.h>
#include <iostream>
#include <stdexcept>
#include <vector>

constexpr int Half = 177156, width=256;
struct alignas(32) Tile { std::uint64_t words[4]; };
using Row = std::array<int,12>;

void require(bool yes, const char *why) { if (!yes) throw std::runtime_error(why); }

__m256i load(const Tile &t) { return _mm256_load_si256(reinterpret_cast<const __m256i*>(&t)); }
void store(Tile &t, __m256i a) { _mm256_store_si256(reinterpret_cast<__m256i*>(&t),a); }

int main(int argc,char **argv) {
    require(argc==4,"usage: verify_core H11.core.i32 first point-after");
    const int first=std::stoi(argv[2]), past=std::stoi(argv[3]);
    require(0<=first && first<past && past<=Half,"wrong limits");
    std::vector<Row> rows(2*Half);
    std::ifstream input(argv[1],std::ios::binary);
    input.read(reinterpret_cast<char*>(rows.data()),rows.size()*sizeof(Row));
    require(input && input.peek()==EOF,"wrong core binary size");
    for(int u=0;u<2*Half;++u) {
        int offset=u<Half?Half:0;
        for(int &v:rows[u]) {
            v-=offset;
            require(0<=v && v<Half,"edge not between opposite colors");
        }
    }
    std::vector<Tile> atLine(Half), atPoint(Half);
    long long tested=0;
    for (int lo=first;lo<past;lo+=width) {
        std::fill(atLine.begin(),atLine.end(),Tile{});
        int amount=std::min(past-lo,width);
        Tile goal{};
        // Seed exactly all point--line pairs at odd distance at most three.
        for (int i=0;i<amount;++i) {
            int root=lo+i, word=i/64;
            auto bit=uint64_t(1)<<(i%64);
            goal.words[word]|=bit;
            for(int l:rows[root]) {
                atLine[l].words[word]|=bit;
                for(int p:rows[Half+l]) if(p!=root)
                    for(int t:rows[p]) if(t!=l) atLine[t].words[word]|=bit;
            }
        }
        // Two true adjacency steps extend odd distance three to odd distance five.
        for (int p=0;p<Half;++p) {
            __m256i mask=_mm256_setzero_si256();
            for(int l:rows[p]) mask=_mm256_or_si256(mask,load(atLine[l]));
            store(atPoint[p],mask);
        }
        const __m256i expected=load(goal);
        for(int l=0;l<Half;++l) {
            __m256i mask=_mm256_setzero_si256();
            for(int p:rows[Half+l]) mask=_mm256_or_si256(mask,load(atPoint[p]));
            __m256i difference=_mm256_xor_si256(mask,expected);
            if(!_mm256_testz_si256(difference,difference)) {
                Tile mismatch{};
                store(mismatch,difference);
                for(int word=0;word<4;++word) if(mismatch.words[word]) {
                    std::cout<<"FAIL point "<<lo+64*word+std::countr_zero(mismatch.words[word])
                             <<" line "<<Half+l<<" verified_pairs_before_tile "<<tested<<'\n';
                    return 2;
                }
            }
        }
        tested+=1LL*amount*Half;
    }
    require(tested==1LL*(past-first)*Half,"count mismatch");
    std::cout<<"H11 opposite verified points ["<<first<<','<<past<<") lines "<<Half
             <<" pairs "<<tested<<" cpu "<<double(std::clock())/CLOCKS_PER_SEC<<'\n';
}
