%{
#include <stdio.h>
#include <string.h>
int yylex(void);
extern int yylineno;
void yyerror(const char *s) { printf("Ligne %d : %s\n", yylineno, s); }

/* Table provisoire. type : 0 = Entier, 1 = Reel. taille 0 = variable simple */
static struct { char nom[64]; int type, taille; } tab[100];
static int n = 0;

static int chercher(const char *nom) {
    for (int i = 0; i < n; i++)
        if (strcmp(tab[i].nom, nom) == 0) return i;
    return -1;
}
static void declarer(const char *nom, int type, int taille) {
    if (chercher(nom) >= 0) yyerror("identificateur deja declare");
    else if (n == 100) yyerror("table des symboles pleine");
    else {
        snprintf(tab[n].nom, 64, "%s", nom);
        tab[n].type = type;
        tab[n++].taille = taille;
    }
}
static int utiliser(const char *nom, int est_tableau) {
    int i = chercher(nom);
    if (i < 0) { yyerror("identificateur non declare"); return -1; }
    if (est_tableau && tab[i].taille == 0) yyerror("ce n'est pas un tableau");
    if (!est_tableau && tab[i].taille > 0) yyerror("indice manquant");
    return tab[i].type;
}
%}

%union { int entier; char *nom; }
%token TABLEAU DE TYPE_ENTIER TYPE_REEL AFFECTATION NB_REEL
%token <nom> IDENTIFIANT
%token <entier> NB_ENTIER
%type <entier> type expr
%left '+' '-'
%left '*' '/'

%%
programme : %empty
          | programme instruction
          ;
instruction : IDENTIFIANT ':' type ';'   { declarer($1, $3, 0); }
  | IDENTIFIANT ':' TABLEAU '[' NB_ENTIER ']' DE type ';'
        { if ($5 > 0) declarer($1, $8, $5);
          else yyerror("la taille doit etre strictement positive"); }
  | IDENTIFIANT ':' TABLEAU '[' error ']' DE type ';'
        { yyerror("la taille doit etre une constante entiere"); yyerrok; }
  | IDENTIFIANT AFFECTATION expr ';'     { utiliser($1, 0); }
  | IDENTIFIANT '[' expr ']' AFFECTATION expr ';'
        { utiliser($1, 1);
          if ($3 == 1) yyerror("l'indice doit etre entier"); }
  ;
type : TYPE_ENTIER { $$ = 0; }
     | TYPE_REEL   { $$ = 1; }
     ;
expr : NB_ENTIER   { $$ = 0; }
     | NB_REEL     { $$ = 1; }
     | IDENTIFIANT { $$ = utiliser($1, 0); }
     | IDENTIFIANT '[' expr ']'
           { $$ = utiliser($1, 1);
             if ($3 == 1) yyerror("l'indice doit etre entier"); }
     | expr '+' expr { $$ = $1 > $3 ? $1 : $3; }
     | expr '-' expr { $$ = $1 > $3 ? $1 : $3; }
     | expr '*' expr { $$ = $1 > $3 ? $1 : $3; }
     | expr '/' expr { $$ = $1 > $3 ? $1 : $3; }
     | '(' expr ')'  { $$ = $2; }
     ;
%%
int main(void) { return yyparse(); }
