#include <stdio.h>
#include "symbol_table.h"

static int echecs = 0;

static void verifier(int condition, const char *message) {
    printf("%s : %s\n", condition ? "OK   " : "ECHEC", message);
    if (!condition) echecs++;
}

int main(void) {
    verifier(ajouter("i", T_ENTIER, 0, 0, 3), "declaration de i acceptee");
    verifier(ajouter("T", T_ENTIER, 1, 5, 4), "declaration de T[5] acceptee");
    verifier(!ajouter("i", T_REEL, 0, 0, 5), "double declaration de i rejetee");
    verifier(chercher("x") == NULL, "variable x non declaree detectee");
    verifier(chercher("T") != NULL && chercher("T")->taille == 5, "taille de T = 5");
    verifier(types_compatibles(T_REEL, T_ENTIER), "Entier vers Reel autorise");
    verifier(!types_compatibles(T_ENTIER, T_REEL), "Reel vers Entier interdit");
    afficher_table();
    return echecs != 0;
}
