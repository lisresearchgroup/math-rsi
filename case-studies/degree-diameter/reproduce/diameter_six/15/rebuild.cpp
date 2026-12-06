#define DD_GRAPH_DEGREE 15
#include "graph.hpp"
#include <charconv>
// Usage: rebuild SOURCE.adjlist.txt construction.tsv [new_vertices] > graph.edges
int main(int argc, char** argv) {
    assert(argc == 3 || argc == 4);
    const int source_order = 1428361;
    const int new_count = argc == 4 ? std::stoi(argv[3]) : 1;
    assert(new_count > 0);
    const int total = source_order + new_count;
    Graph graph = read_graph(argv[1], source_order);
    long long expected_edges = std::accumulate(graph.degree.begin(), graph.degree.end(), 0LL) / 2;
    graph.rows.resize(total);
    graph.degree.resize(total, 0);
    std::ifstream recipe(argv[2]);
    assert(recipe);
    std::string operation;
    for (int a, b; recipe >> operation >> a >> b;) {
        assert(a >= 0 && a < total && b >= 0 && b < total && a != b);
        if (operation == "remove") {
            graph.disconnect(a, b);
            --expected_edges;
        }
        else {
            const auto end = graph.rows[a].begin() + graph.degree[a];
            assert(operation == "add" && std::find(graph.rows[a].begin(), end, b) == end);
            graph.connect(a, b);
            ++expected_edges;
        }
    }
    assert(recipe.eof());
    std::array<char, 1<<16> buffer;
    char* out = buffer.data();
    auto flush = [&] {
        const size_t length = out - buffer.data();
        if (std::fwrite(buffer.data(), 1, length, stdout) != length) std::exit(1);
        out = buffer.data();
    };
    long long edges = 0;
    for (int a = 0; a < total; ++a) {
        auto row = graph.rows[a];
        const auto end = row.begin() + graph.degree[a];
        std::sort(row.begin(), end);
        assert(std::adjacent_find(row.begin(), end) == end);
        for (auto i = row.begin(); i != end; ++i) {
            const int b = *i;
            assert(a != b);
            if (b < a) continue;
            if (buffer.data() + buffer.size() - out < 24) flush();
            out = std::to_chars(out, out + 11, a).ptr;
            *out++ = ' ';
            out = std::to_chars(out, out + 11, b).ptr;
            *out++ = '\n';
            ++edges;
        }
    }
    flush();
    assert(edges == expected_edges);
    std::fprintf(stderr, "vertices %d edges %lld maximum_degree %d\n",
                 total, edges, *std::max_element(graph.degree.begin(), graph.degree.end()));
}
