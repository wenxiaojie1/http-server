FLAGS = -Wall -g

all: server clean

server: main parser
	mkdir -p bin
	gcc main.o parser.o -o bin/server $(FLAGS)

main:
	gcc main.c -c $(FLAGS)

parser:
	gcc src/parser.c -c $(FLAGS)

clean:
	rm -f main.o parser.o
