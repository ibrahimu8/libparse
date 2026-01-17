#!/data/data/com.termux/files/usr/bin/bash
cat > Makefile << 'MAKEFILE_EOF'
CC = gcc
CFLAGS = -I./include -Wall
OBJS = src/parser.tab.o src/lex.yy.o src/depgraph.o src/api.o

all: libparse.a

libparse.a: $(OBJS)
ar rcs $@ $^

src/parser.tab.o: src/parser.y
cd src && bison -d parser.y
$(CC) $(CFLAGS) -c src/parser.tab.c -o $@

src/lex.yy.o: src/scanner.l
cd src && flex scanner.l
$(CC) $(CFLAGS) -c src/lex.yy.c -o $@

src/depgraph.o: src/depgraph.c include/libparse.h
$(CC) $(CFLAGS) -c src/depgraph.c -o $@

src/api.o: src/api.c include/libparse.h
$(CC) $(CFLAGS) -c src/api.c -o $@

clean:
rm -f src/*.o src/parser.tab.* src/lex.yy.c libparse.a

test: libparse.a
$(CC) $(CFLAGS) -o test_program tests/test_basic.c libparse.a
./test_program

.PHONY: all clean test
MAKEFILE_EOF
echo "Makefile created with hard tabs."
