# Mini-compilateur INF325 - Projet 3 : Boucles et tableaux

## Étapes pour les membres du groupe

### 1. Accepter l'invitation
https://github.com/Brice-Emmanuel/MINI_COMPILATEUR/invitations

### 2. Installer les outils (Ubuntu ou WSL2)
```bash
sudo apt update
sudo apt install flex bison gcc make git
```

### 3. Se présenter à Git (une seule fois)
```bash
git config --global user.name "Ton Nom"
git config --global user.email "ton-email@exemple.com"
```

### 4. Récupérer le projet (une seule fois)
```bash
git clone https://github.com/Brice-Emmanuel/MINI_COMPILATEUR.git
cd MINI_COMPILATEUR
```

### 5. Avant de travailler
```bash
git pull
```

### 6. Après avoir travaillé
```bash
git add .
git commit -m "Ce que j'ai fait"
git pull --no-rebase --no-edit
git push
```

Au push : Username = ton pseudo GitHub, Password = ton token
(https://github.com/settings/tokens/new, cocher "repo").
Ne partagez jamais votre token.

## Organisation
- `src/` : lexer.l (Flex), parser.y (Bison), table des symboles (C)
- `tests/` : algorithmes valides et invalides
- `docs/` : grammaire et rapports
