%{
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}
%option noyywrap yylineno nounput noinput
%%
"Tableau"               { return TABLEAU; }
"de"                    { return DE; }
"Entier"                { return TYPE_ENTIER; }
"Reel"                  { return TYPE_REEL; }
[0-9]+"."[0-9]+         { return NB_REEL; }
[0-9]+                  { yylval.entier = atoi(yytext); return NB_ENTIER; }
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.nom = strdup(yytext); return IDENTIFIANT; }
"<-"                    { return AFFECTATION; }
[ \t\r\n]+              { }
.                       { return yytext[0]; }
%%
