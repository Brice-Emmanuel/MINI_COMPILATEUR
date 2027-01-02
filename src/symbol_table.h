#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef enum { T_ERR, T_ENTIER, T_REEL, T_BOOL } Type;

typedef struct {
    char *nom;
    Type type;      /* type de la variable ou des elements */
    int tableau;    /* nature : 0 = variable, 1 = tableau */
    int taille;     /* 0 pour une variable simple */
    int ligne;      /* ligne de la declaration */
} Symbole;

/* Retourne 1 si ajoute, 0 si double declaration (ou memoire pleine). */
int ajouter(const char *nom, Type type, int tableau, int taille, int ligne);
/* Retourne NULL si la variable n'est pas declaree.
   Le pointeur n'est plus valable apres un nouvel ajout. */
Symbole *chercher(const char *nom);
/* Retourne 1 si on peut affecter "source" a "cible". */
int types_compatibles(Type cible, Type source);
const char *nom_type(Type t);
void afficher_table(void);

#endif
