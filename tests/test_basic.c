#include <stdio.h>
#include "libparse.h"
int main() {
    DepGraph graph;
    if (parse_file_to_graph("test_input.c", &graph) == 0) {
        graph_print_json(&graph);
        return 0;
    } else {
        printf("Parse failed.\n");
        return 1;
    }
}
