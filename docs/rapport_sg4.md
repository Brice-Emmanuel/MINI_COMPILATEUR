# Sous-groupe 4 : table des symboles

## Structure
Chaque symbole contient : nom, type, nature (variable ou tableau), taille et ligne de declaration.
La table est un tableau de 500 cases avec recherche lineaire : simple et suffisant pour de petits algorithmes.
La portee n'est pas geree, car le Projet 3 n'a pas de sous-programmes.

## Erreurs detectees avec la table
| Erreur | Moyen |
| --- | --- |
| Double declaration | ajouter() retourne 0 |
| Variable non declaree | chercher() retourne NULL |
| Types incompatibles | types_compatibles() retourne 0 |

Le parseur appelle ces fonctions et affiche le message avec le numero de ligne.

## Demonstration
    gcc -Wall -Wextra -Isrc src/symbol_table.c tests/test_symboles.c -o test_symboles
    ./test_symboles
