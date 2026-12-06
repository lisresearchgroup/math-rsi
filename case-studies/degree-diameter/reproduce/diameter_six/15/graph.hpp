#pragma once
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>

#ifdef DD_GRAPH_DEGREE
constexpr int limit=DD_GRAPH_DEGREE;
#else
constexpr int limit=13;
#endif
struct Graph {
    std::vector<std::array<int,limit>> rows;
    std::vector<int> degree;
    explicit Graph(int n):rows(n),degree(n,0) {}
    void append(int u,int v) {
        assert(degree[u]<limit);
        rows[u][degree[u]++]=v;
    }
    void connect(int u,int v) {append(u,v);append(v,u);}
    void drop(int u,int v) {
        auto first=rows[u].begin(),last=first+degree[u];
        auto pos=std::find(first,last,v);
        assert(pos!=last);
        *pos=rows[u][--degree[u]];
    }
    void disconnect(int u,int v) {drop(u,v);drop(v,u);}
};
Graph read_graph(const char* name, int vertex_count=538740) {
    std::ifstream stream(name,std::ios::binary|std::ios::ate);assert(stream);
    std::string data(stream.tellg(),'\0');stream.seekg(0);stream.read(data.data(),data.size());
    Graph g(vertex_count);int column=0,vertex=-1,next_label=0;
    for(size_t i=0;i<data.size();) {
        if(data[i]=='\n'){column=0;++i;continue;}
        if(data[i]<'0'||data[i]>'9'){++i;continue;}
        int v=0;while(i<data.size()&&data[i]>='0'&&data[i]<='9')v=10*v+data[i++]-'0';
        if(column++==0){vertex=v;assert(v==next_label++);}
        else g.append(vertex,v);
    }
    assert(next_label==vertex_count);
    return g;
}
struct Ball {
    std::vector<int> order;
    std::vector<int8_t> dist;
    std::vector<unsigned short> first_step;
    Ball(const Graph& g,int r,bool directions):dist(g.degree.size(),-1) {
        if(directions)first_step.resize(dist.size(),0);
        order.reserve(dist.size());order.push_back(r);dist[r]=0;
        for(size_t k=0;k<order.size();++k) {
            int u=order[k],d=dist[u]+1;
            for(int i=0;i<g.degree[u];++i) {
                int v=g.rows[u][i];
                if(dist[v]<0){dist[v]=d;order.push_back(v);}
                if(directions && dist[v]==d)
                    first_step[v]|=u==r?1u<<i:first_step[u];
            }
        }
        assert(order.size()==dist.size());
    }
    int eccentricity() const {return dist[order.back()];}
    int over_six() const {return std::count_if(dist.begin(),dist.end(),[](auto d){return d>6;});}
};
