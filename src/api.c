#include "libparse.h"
#include <stdio.h>

extern DepGraph g;
extern int yyparse(void);
extern FILE *yyin;

int parse_file_to_graph(const char *filename, DepGraph *out_graph) {
    FILE *f = fopen(filename, "r");
    if (!f) return -1;
    yyin = f;
    graph_init(&g);
    int result = yyparse();
    fclose(yyin);
    *out_graph = g;
    return result;
}
