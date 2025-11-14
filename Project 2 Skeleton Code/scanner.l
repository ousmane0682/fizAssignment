/* CMSC 430 Compiler Theory and Design
Project 2 Skeleton
UMGC CITE
Summer 2023 */

/* This file contains flex input file */

%{
#include <cstdio>
#include <string>

using namespace std;

#include "listing.h"
#include "tokens.h"

%}

%option noyywrap

ws [ \t\r]+
comment "//".*\n
line [\n]
id [A-Za-z]([A-Za-z0-9])*
digit [0-9]
dec {digit}+
real1 {dec}"."{dec}([eE][+-]?{dec})?
real2 {dec}[eE][+-]?{dec}      /* 1e-2 */
real3 "."{dec}([eE][+-]?{dec})? /* .45 or .45E2 */
char '.'
punc [\(\),:;]
%%

{ws}            { ECHO; }
{comment}       { ECHO; nextLine(); }
{line}          { ECHO; nextLine(); }

/* Operators and punctuation */
"+"             { ECHO; return(ADDOP); }
"*"             { ECHO; return(MULOP); }
"&"             { ECHO; return(ANDOP); }
"<"             { ECHO; return(RELOP); }
"=>"            { ECHO; return(ARROW); }

/* Keywords */
begin           { ECHO; return(BEGIN_); }
case            { ECHO; return(CASE); }
character       { ECHO; return(CHARACTER); }
else            { ECHO; return(ELSE); }
end             { ECHO; return(END); }
endswitch       { ECHO; return(ENDSWITCH); }
function        { ECHO; return(FUNCTION); }
integer         { ECHO; return(INTEGER); }
real            { ECHO; return(REAL); }
is              { ECHO; return(IS); }
list            { ECHO; return(LIST); }
of              { ECHO; return(OF); }
others          { ECHO; return(OTHERS); }
returns         { ECHO; return(RETURNS); }
switch          { ECHO; return(SWITCH); }
when            { ECHO; return(WHEN); }
if              { ECHO; return(IF); }
elsif           { ECHO; return(ELSIF); }
endif           { ECHO; return(ENDIF); }
fold            { ECHO; return(FOLD); }
left            { ECHO; return(LEFT); }
right           { ECHO; return(RIGHT); }

/* Literals and identifiers */
{real1}         { ECHO; return(REAL_LITERAL); }
{real2}         { ECHO; return(REAL_LITERAL); }
{real3}         { ECHO; return(REAL_LITERAL); }

{id}            { ECHO; return(IDENTIFIER); }
{dec}           { ECHO; return(INT_LITERAL); }
{char}          { ECHO; return(CHAR_LITERAL); }
{punc}          { ECHO; return(yytext[0]); }

/* Anything else */
.               { ECHO; appendError(LEXICAL, yytext); }

%%
