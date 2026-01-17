libparse

A minimal C dependency graph parser built on Termux.

What it does

Parses a subset of C (functions, calls, return statements) and outputs a JSON graph of function dependencies.

Build

gcc -I./include -c src/parser.tab.c -o src/parser.tab.o
gcc -I./include -c src/lex.yy.c -o src/lex.yy.o
gcc -I./include -c src/depgraph.c -o src/depgraph.o
gcc -I./include -c src/api.c -o src/api.o
ar rcs libparse.a src/*.o

Usage

```c
#include "include/libparse.h"
DepGraph g;
parse_file_to_graph("your_file.c", &g);
graph_print_json(&g);
```

Example

Input (test.c):

```c
int foo() { bar(); }
int bar() { return 0; }
```

Output:

```json
[
  {"name": "foo", "deps": ["bar"]},
  {"name": "bar", "deps": []}
]
```

Constraints

Built under Termux constraints. Handles only a tiny C subset. No preprocessor, no pointers, no structs.

Project Origin

Built in a single focused session to prove that a full compiler front-end could be built under extreme constraints (Termux on mobile). The core is a hand-written lexer (Flex) and parser (Bison) that tracks function call dependencies.

License

MIT

---
