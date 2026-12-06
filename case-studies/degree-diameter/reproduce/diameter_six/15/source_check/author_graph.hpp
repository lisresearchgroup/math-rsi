#pragma once
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <fstream>
#include <iostream>
#include <vector>

constexpr int H=177156,B=2*H,C=4*B,N=1428361,T=N-C;
struct Row { std::array<int,15> adj{}; int degree=0; };
void require(bool val, const char *reason) {
    if (!val) throw std::runtime_error(reason);
}
bool has(const Row &row, int v) {
    return std::binary_search(row.adj.begin(),row.adj.begin()+row.degree,v);
}
template<class Data>
void write_binary(const char *name,const Data &data) {
    std::ofstream out(name,std::ios::binary);
    out.write(reinterpret_cast<const char *>(data.data()),data.size()*sizeof(data[0]));
    require(bool(out),"output write");
}

inline std::vector<Row> read_author(const char *source) {
    std::FILE *input=std::fopen(source,"r");
    require(input!=nullptr,"input open");
    std::vector<Row> g(N);
    long long arcs=0;
    char buffer[320];
    for (int u=0;u<N;++u) {
        require(std::fgets(buffer,sizeof(buffer),input)!=nullptr,"short input");
        char *end;
        require(std::strtol(buffer,&end,10)==u && end!=buffer,"mistyped row id");
        Row &row=g[u];
        char *field=end;
        for (;;) {
            long v=std::strtol(field,&end,10);
            if (end==field) break;
            require(0<=v && v<N && u!=v && row.degree<15,"bad vertex, loop, or degree exceeded");
            row.adj[row.degree++]=v;
            field=end;
        }
        std::sort(row.adj.begin(),row.adj.begin()+row.degree);
        require(std::adjacent_find(row.adj.begin(),row.adj.begin()+row.degree)==row.adj.begin()+row.degree,
                "duplicate incidence");
        arcs+=row.degree;
    }
    require(std::fgets(buffer,sizeof(buffer),input)==nullptr,"extra source row");
    std::fclose(input);
    require(arcs==2LL*10692016,"wrong number of arcs");
    for(int u=0;u<N;++u) for(int j=0;j<g[u].degree;++j)
        require(has(g[g[u].adj[j]],u),"nonreciprocal edge");

    return g;
}
