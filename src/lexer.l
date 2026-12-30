%{
#include <stdio.h>
#define AFFICHER(nom) printf("Ligne %d : %s(%s)\n", yylineno, nom, yytext)
int erreurs = 0;
%}
%option noyywrap yylineno nounput noinput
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

[0-9]+"."[0-9]+         { AFFICHER("REEL"); }
[0-9]+                  { AFFICHER("ENTIER"); }
[a-zA-Z_][a-zA-Z0-9_]*  { AFFICHER("IDENTIFIANT"); }
\"[^"\n]*\"             { AFFICHER("CHAINE"); }

"<-"                         { AFFICHER("AFFECTATION"); }
"<="|">="|"<>"|"<"|">"|"="   { AFFICHER("COMPARAISON"); }
"+"|"-"|"*"|"/"              { AFFICHER("OPERATEUR"); }
"["             { AFFICHER("CROCHET_OUVRANT"); }
"]"             { AFFICHER("CROCHET_FERMANT"); }
"("             { AFFICHER("PARENTHESE_OUVRANTE"); }
")"             { AFFICHER("PARENTHESE_FERMANTE"); }
";"             { AFFICHER("POINT_VIRGULE"); }
":"             { AFFICHER("DEUX_POINTS"); }
","             { AFFICHER("VIRGULE"); }

[ \t\r\n]+      { /* ignorer les espaces */ }
[\xC2-\xF4][\x80-\xBF]+ |
.               { printf("Ligne %d : ERREUR LEXICALE : caractere interdit (%s)\n", yylineno, yytext); erreurs++; }
%%
int main(void) {
    yylex();
    return erreurs ? 1 : 0;
}
