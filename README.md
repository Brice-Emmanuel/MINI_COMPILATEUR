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

### 5. Créer sa branche (une seule fois)
```bash
git checkout -b prenom-tache
```

### 6. Avant de travailler
```bash
git checkout prenom-tache
git pull --no-rebase --no-edit origin main
```

### 7. Envoyer son travail
```bash
git add .
git commit -m "Ce que j ai fait"
git push -u origin prenom-tache
```

### 8. Partie terminée
Sur GitHub : "Compare & pull request". Ne jamais pousser sur main.
Le mot de passe du push est votre token (case "repo").

## Organisation
- `src/` : lexer.l (Flex), parser.y (Bison), table des symboles (C)
- `tests/` : algorithmes valides et invalides
- `docs/` : grammaire et rapports
