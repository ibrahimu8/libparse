#ifndef LIBPARSE_H
#define LIBPARSE_H

#define MAX_FUNCTIONS 50
#define MAX_DEPS 20

typedef struct {
    char name[64];
    char deps[MAX_DEPS][64];
    int dep_count;
} Function;

typedef struct {
    Function functions[MAX_FUNCTIONS];
    int count;
} DepGraph;

void graph_init(DepGraph *g);
void graph_add_function(DepGraph *g, const char *name);
void graph_add_dependency(DepGraph *g, const char *caller, const char *callee);
void graph_print_json(const DepGraph *g);
int parse_file_to_graph(const char *filename, DepGraph *out_graph);

#endif
