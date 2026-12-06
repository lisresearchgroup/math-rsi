#include "author_graph.hpp"

#include <cstdint>
#include <string>
#include <utility>

using Pair=std::pair<int,int>;
using Witness=std::array<int32_t,5>;

std::vector<Pair> read_pairs(const char *path) {
    std::ifstream in(path,std::ios::binary);
    require(bool(in),"residual pair file open");
    std::vector<Pair> data;
    int32_t v[2];
    while(in.read(reinterpret_cast<char *>(v),sizeof(v))) {
        require(0<=v[0] && v[0]<v[1] && v[1]<N,"invalid pair");
        data.emplace_back(v[0],v[1]);
    }
    require(in.eof() && in.gcount()==0,"incomplete pair data");
    std::sort(data.begin(),data.end());
    data.erase(std::unique(data.begin(),data.end()),data.end());
    return data;
}

struct Root3 {
    std::vector<int> stamp=std::vector<int>(N,-1);
    std::vector<int> code=std::vector<int>(N);
    std::vector<int> queue;
    int root=-1;
    void mark(const std::vector<Row> &g,int u) {
        root=u;
        stamp[u]=u;
        code[u]=0;
        queue.assign({u});
        size_t pos=0;
        for(int step=0;step<3;++step) {
            size_t limit=queue.size();
            while(pos<limit) {
                int v=queue[pos++];
                for(int i=0;i<g[v].degree;++i) {
                    int w=g[v].adj[i];
                    if(stamp[w]==u) continue;
                    stamp[w]=u;
                    code[w]=(code[v]&4095) | (i<<(4*step)) | ((step+1)<<12);
                    queue.push_back(w);
                }
            }
        }
    }

    std::pair<int,int> meet(const std::vector<Row> &g,int v) const {
        if(stamp[v]==root) return {v,0};
        for(int i=0;i<g[v].degree;++i) {
            int a=g[v].adj[i];
            if(stamp[a]==root) return {a,i|(1<<12)};
            for(int j=0;j<g[a].degree;++j) {
                int b=g[a].adj[j];
                if(b==v) continue;
                if(stamp[b]==root) return {b,i|(j<<4)|(2<<12)};
                for(int k=0;k<g[b].degree;++k) {
                    int c=g[b].adj[k];
                    if(c!=a && stamp[c]==root) return {c,i|(j<<4)|(k<<8)|(3<<12)};
                }
            }
        }
        return {-1,0};
    }
};

int follow(const std::vector<Row> &g,int start,int code) {
    for(int i=0;i<(code>>12);++i) {
        int port=(code>>(4*i))&15;
        require(port<g[start].degree,"certificate has a padding port");
        start=g[start].adj[port];
    }
    return start;
}

int main(int argc,char **argv) {
    require(argc==4 || argc==6,"usage: verify_residual source.txt pairs.i32 out.i32 [first-index past-index]");
    const auto data=read_pairs(argv[2]);
    size_t lo=argc==6?std::stoull(argv[4]):0;
    size_t hi=argc==6?std::stoull(argv[5]):data.size();
    require(lo<=hi && hi<=data.size(),"residual interval");
    std::cout<<"Unique residual pair count "<<data.size()<<" checking ["<<lo<<','<<hi<<")\n"<<std::flush;
    const auto g=read_author(argv[1]);
    Root3 balls;
    std::ofstream out(argv[3],std::ios::binary);
    size_t bad=0;
    for(size_t index=lo;index<hi;++index) {
        auto [u,v]=data[index];
        if(u!=balls.root) balls.mark(g,u);
        auto [mid,fromRight]=balls.meet(g,v);
        if(mid<0) {
            ++bad;
            if(bad<=40) std::cout<<"FAIL exact distance six pair "<<u<<' '<<v<<'\n';
            continue;
        }
        int left=balls.code[mid];
        require(follow(g,u,left)==mid && follow(g,v,fromRight)==mid,"code or path verification failed");
        const Witness row={u,v,mid,left,fromRight};
        out.write(reinterpret_cast<const char*>(row.data()),sizeof(row));
    }
    require(bool(out),"certificate output write");
    std::cout<<"Actual original adjacency verified "<<hi-lo<<" residual pairs, failures "
             <<bad<<" CPU "<<double(std::clock())/CLOCKS_PER_SEC<<'\n';
    return bad!=0;
}
