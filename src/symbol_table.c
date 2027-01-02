#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

#define MAX_SYMBOLES 500

static Symbole table[MAX_SYMBOLES];
static int nb = 0;

Symbole *chercher(const char *nom) {
    for (int i = 0; i < nb; i++)
        if (strcmp(table[i].nom, nom) == 0)
            return &table[i];
    return NULL;
}

int ajouter(const char *nom, Type type, int tableau, int taille, int ligne) {
    if (chercher(nom) != NULL || nb == MAX_SYMBOLES)
        return 0;
    char *copie = malloc(strlen(nom) + 1);
    if (copie == NULL)
        return 0;
    strcpy(copie, nom);
    table[nb].nom = copie;
    table[nb].type = type;
    table[nb].tableau = tableau;
    table[nb].taille = tableau ? taille : 0;
    table[nb].ligne = ligne;
    nb++;
    return 1;
}

int types_compatibles(Type cible, Type source) {
    if (cible == T_ERR || source == T_ERR)
        return 1;   /* erreur deja signalee : ne pas la repeter */
    if (cible == source)
        return 1;
    return cible == T_REEL && source == T_ENTIER;
}

const char *nom_type(Type t) {
    switch (t) {
        case T_ENTIER: return "Entier";
        case T_REEL:   return "Reel";
        case T_BOOL:   return "Booleen";
        default:       return "inconnu";
    }
}

void afficher_table(void) {
    printf("\n--- Table des symboles ---\n");
    printf("%-12s %-9s %-8s %s\n", "Nom", "Nature", "Type", "Taille");
    for (int i = 0; i < nb; i++) {
        printf("%-12s %-9s %-8s ", table[i].nom,
               table[i].tableau ? "tableau" : "variable", nom_type(table[i].type));
        if (table[i].tableau) printf("%d\n", table[i].taille);
        else printf("-\n");
    }
}
