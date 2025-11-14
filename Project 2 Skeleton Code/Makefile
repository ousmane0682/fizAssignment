# Makefile for Project 2 Skeleton

CC = g++
FLEX = flex
BISON = bison

SRC = listing.cc parser.c scanner.c
OBJS = listing.o parser.o scanner.o

all: compile

compile: $(OBJS)
	$(CC) -o compile $(OBJS)

listing.o: listing.cc listing.h
	$(CC) -c listing.cc

parser.c: parser.y
	$(BISON) -d -v parser.y
	mv parser.tab.c parser.c
	cp parser.tab.h tokens.h

parser.o: parser.c listing.h
	$(CC) -c parser.c

scanner.c: scanner.I
	$(FLEX) scanner.I
	mv lex.yy.c scanner.c

scanner.o: scanner.c listing.h tokens.h
	$(CC) -c scanner.c

clean:
	rm -f compile $(OBJS) parser.c parser.tab.c parser.tab.h scanner.c lex.yy.c tokens.h

.PHONY: all clean
