%{
#include <stdio.h>
#define AFFICHER(nom) printf("Ligne %d : %s(%s)\n", yylineno, nom, yytext)
%}
%option noyywrap yylineno
%%
"Algorithme"    { AFFICHER("ALGORITHME"); }
"Variables"     { AFFICHER("VARIABLES"); }
"Debut"         { AFFICHER("DEBUT"); }
"Fin"           { AFFICHER("FIN"); }
"Tableau"       { AFFICHER("TABLEAU"); }
"de"            { AFFICHER("DE"); }
"Entier"        { AFFICHER("TYPE_ENTIER"); }
"Reel"          { AFFICHER("TYPE_REEL"); }
"Pour"          { AFFICHER("POUR"); }
"JusquA"        { AFFICHER("JUSQUA"); }
"Faire"         { AFFICHER("FAIRE"); }
"FinPour"       { AFFICHER("FINPOUR"); }
"TantQue"       { AFFICHER("TANTQUE"); }
"FinTantQue"    { AFFICHER("FINTANTQUE"); }
"Repeter"       { AFFICHER("REPETER"); }
"Lire"          { AFFICHER("LIRE"); }
"Ecrire"        { AFFICHER("ECRIRE"); }

[0-9]+"."[0-9]+         { AFFICHER("NB_REEL"); }
[0-9]+                  { AFFICHER("NB_ENTIER"); }
[a-zA-Z_][a-zA-Z0-9_]*  { AFFICHER("IDENTIFIANT"); }
\"[^"\n]*\"             { AFFICHER("CHAINE"); }

"<-"            { AFFICHER("AFFECTATION"); }
"<="|">="|"<>"|"<"|">"|"="   { AFFICHER("COMPARAISON"); }
"+"|"-"|"*"|"/"              { AFFICHER("OPERATEUR"); }
"("|")"|"["|"]"|","|";"|":"  { AFFICHER("SEPARATEUR"); }

[ \t\r\n]+      { /* ignorer les espaces */ }
.               { printf("Ligne %d : ERREUR LEXICALE (%s)\n", yylineno, yytext); }
%%
int main(void) { yylex(); return 0; }
