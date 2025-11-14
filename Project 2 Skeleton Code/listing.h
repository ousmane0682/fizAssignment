// CMSC 430 Compiler Theory and Design
// Project 2 Skeleton
// UMGC CITE
// Summer 2023

// This file contains the function prototypes for the functions that produce
// the compilation listing

#ifndef LISTING_H
#define LISTING_H

#include <string>

enum ErrorCategories {LEXICAL, SYNTAX, GENERAL_SEMANTIC, DUPLICATE_IDENTIFIER,
UNDECLARED};

void firstLine();
void nextLine();
int lastLine();
void appendError(ErrorCategories errorCategory, std::string message);

#endif // LISTING_H
