#include "source_check/author_graph.hpp"

#include <cstring>
#include <immintrin.h>
#include <numeric>
#include <set>
#include <string>

constexpr int NewN=N+2, Width=256;
struct alignas(32) Tile { uint64_t values[4]; };

__m256i load(const Tile &x) { return _mm256_load_si256(reinterpret_cast<const __m256i*>(&x)); }
void put(Tile &x, __m256i v) { _mm256_store_si256(reinterpret_cast<__m256i*>(&x),v); }

void change(Row &row,int v,bool add) {
    auto first=row.adj.begin(),past=first+row.degree;
    auto it=std::lower_bound(first,past,v);
    if(add) {
        require(row.degree<15 && (it==past || *it!=v),"paid insertion exceeds cumulative degree or duplicates");
        std::move_backward(it,past,past+1);
        *it=v;
        ++row.degree;
    } else {
        require(it!=past && *it==v,"deletion absent");
        std::move(it+1,past,it);
        --row.degree;
    }
}

std::vector<int> ball_two(const std::vector<Row> &g,int root) {
    std::vector<int> vertices{root};
    for(int i=0;i<g[root].degree;++i) {
        int v=g[root].adj[i];
        vertices.push_back(v);
        auto stop=g[v].adj.begin()+g[v].degree;
        vertices.insert(vertices.end(),g[v].adj.begin(),stop);
    }
    std::sort(vertices.begin(),vertices.end());
    vertices.erase(std::unique(vertices.begin(),vertices.end()),vertices.end());
    return vertices;
}

std::pair<int,std::vector<int>> full_new_root(const std::vector<Row> &g,int source,int target) {
    std::vector<int> parent(NewN,-1),dist(NewN,-1),queue{source};
    queue.reserve(NewN);
    dist[source]=0;
    for(size_t pos=0;pos<queue.size();++pos) {
        int u=queue[pos];
        for(int p=0;p<g[u].degree;++p) {
            int v=g[u].adj[p];
            if(dist[v]>=0) continue;
            dist[v]=dist[u]+1;
            parent[v]=u;
            queue.push_back(v);
        }
    }
    require(queue.size()==NewN,"new root is disconnected");
    int radius=*std::max_element(dist.begin(),dist.end());
    require(radius==6,"eccentricity mismatch");
    std::vector<int> route;
    for(int y=target;y>=0;y=parent[y]) route.push_back(y);
    std::reverse(route.begin(),route.end());
    require(route.front()==source && route.back()==target && int(route.size())==dist[target]+1,"root path reconstruct");
    return {radius,route};
}

int main(int argc,char **argv) {
    require(argc==3,"usage: verify source.adj recipe.tsv < final.edges");
    const auto original=read_author(argv[1]);
    auto graph=original;
    graph.resize(NewN);
    std::vector<int> affected;
    std::set<int> used;
    std::ifstream recipe(argv[2]);
    require(bool(recipe),"recipe open");
    int removes=0,adds=0;
    std::string op;
    for(int u,v;recipe>>op>>u>>v;) {
        require(0<=u && u<NewN && 0<=v && v<NewN && u!=v,"invalid recipe endpoint");
        require(op=="add" || op=="remove","invalid recipe operation");
        bool add=op=="add";
        if(!add) {
            require(u<N && v<N && has(original[u],v),"deleted edge was not in original");
            ++removes;
            for(int x:{u,v}) {
                const auto ball=ball_two(original,x);
                affected.insert(affected.end(),ball.begin(),ball.end());
                std::cout<<"Removed-edge original radius-two neighborhood "<<x<<" size "<<ball.size()<<'\n';
            }
        } else {
            ++adds;
        }
        change(graph[u],v,add);
        change(graph[v],u,add);
        used.insert(u);
        used.insert(v);
    }
    require(recipe.eof() && removes==2 && adds==32,"malformed or unexpected joint recipe");

    // The actual published edge stream must be exactly the amended sorted rows.
    long long edges=0;
    std::array<int,16> degrees{};
    char row[128];
    for(int u=0;u<NewN;++u) {
        const auto &r=graph[u];
        ++degrees[r.degree];
        for(int j=0;j<r.degree;++j) {
            int v=r.adj[j];
            require(has(graph[v],u),"nonreciprocal amended edge");
            if(u>v) continue;
            require(std::fgets(row,sizeof(row),stdin)!=nullptr,"literal stream ends early");
            char *split,*end;
            int a=std::strtol(row,&split,10),b=std::strtol(split,&end,10);
            require(split!=row && end!=split && a==u && b==v,"literal graph and replay differ");
            ++edges;
        }
    }
    require(std::fgets(row,sizeof(row),stdin)==nullptr,"literal edge stream has more rows");
    require(edges==10692046 && degrees[15]>0 && graph[N].degree==15 && graph[N+1].degree==15,"order/edges/degree mismatch");
    std::cout<<"Literal match "<<NewN<<" vertices "<<edges<<" edges, true degree counts";
    for(int d=0;d<=15;++d) if(degrees[d]) std::cout<<' '<<d<<':'<<degrees[d];
    std::cout<<" changed endpoints "<<used.size()<<'\n';

    std::sort(affected.begin(),affected.end());
    affected.erase(std::unique(affected.begin(),affected.end()),affected.end());
    require(affected.size()==844,"wrong affected root count");
    std::ofstream rootList("AFFECTED_OLD_ROOTS.tsv");
    for(int r:affected) rootList<<r<<'\n';

    std::vector<Tile> current(NewN),next(NewN);
    for(size_t off=0;off<affected.size();off+=Width) {
        auto count=std::min<size_t>(Width,affected.size()-off);
        std::fill(current.begin(),current.end(),Tile{});
        Tile expected{};
        for(size_t i=0;i<count;++i) {
            const int root=affected[off+i], word=i/64;
            const auto bit=uint64_t(1)<<(i%64);
            expected.values[word]|=bit;
            for(int v:ball_two(graph,root)) current[v].values[word]|=bit;
        }
        for(int steps=3;steps<=6;++steps) {
            for(int u=0;u<NewN;++u) {
                const auto &r=graph[u];
                auto mask=load(current[u]);
                for(int p=0;p<r.degree;++p) mask=_mm256_or_si256(mask,load(current[r.adj[p]]));
                put(next[u],mask);
            }
            current.swap(next);
        }
        const auto desired=load(expected);
        for(const auto &entry:current) {
            auto miss=_mm256_xor_si256(load(entry),desired);
            require(_mm256_testz_si256(miss,miss),"an affected old root has a target beyond six");
        }
    }
    auto [radius0,route0]=full_new_root(graph,N,N+1);
    auto [radius1,route1]=full_new_root(graph,N+1,N);
    require(route0.size()==route1.size(),"new roots shortest-distance inconsistency");
    std::cout<<"844 affected original roots all reach "<<NewN<<" vertices within 6. Checked ordered pairs "
             <<1LL*NewN*affected.size()<<'\n';
    std::cout<<"New root eccentricities "<<radius0<<' '<<radius1<<". Distance "<<route0.size()-1<<" shortest actual route";
    for(int r:route0) std::cout<<' '<<r;
    std::cout<<"\nCPU "<<double(std::clock())/CLOCKS_PER_SEC<<"\n";
}
