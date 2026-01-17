#include "libparse.h"
#include <stdio.h>
#include <string.h>

void graph_init(DepGraph *g) {
    g->count = 0;
}

void graph_add_function(DepGraph *g, const char *name) {
    if (g->count >= MAX_FUNCTIONS) return;
    strncpy(g->functions[g->count].name, name, sizeof(g->functions[g->count].name) - 1);
    g->functions[g->count].dep_count = 0;
    g->count++;
}

void graph_add_dependency(DepGraph *g, const char *caller, const char *callee) {
    for (int i = 0; i < g->count; i++) {
        if (strcmp(g->functions[i].name, caller) == 0) {
            if (g->functions[i].dep_count >= MAX_DEPS) return;
            for (int j = 0; j < g->functions[i].dep_count; j++) {
                if (strcmp(g->functions[i].deps[j], callee) == 0) return;
            }
            strncpy(g->functions[i].deps[g->functions[i].dep_count], callee, 63);
            g->functions[i].dep_count++;
            return;
        }
    }
}

void graph_print_json(const DepGraph *g) {
    printf("[\n");
    for (int i = 0; i < g->count; i++) {
        printf("  {\"name\": \"%s\", \"deps\": [", g->functions[i].name);
        for (int j = 0; j < g->functions[i].dep_count; j++) {
            printf("\"%s\"%s", g->functions[i].deps[j], (j < g->functions[i].dep_count - 1) ? ", " : "");
        }
        printf("]}%s\n", (i < g->count - 1) ? "," : "");
    }
    printf("]\n");
}
