# TP — Ordonnancement de tâches (C++)

Ce dépôt contient un projet C++ d’**ordonnancement de tâches avec contraintes de précédence** (calcul des dates au plus tôt/au plus tard, chemin critique, etc. selon le TP).  
Le code principal se trouve dans `src/` :

- `main.cpp`
- `utilities.cpp`
- `utilities.h`

## 🚀 Objectif pédagogique
- Manipuler des graphes de dépendances (précédences entre tâches).
- Calculer des métriques d’ordonnancement (dates au plus tôt/au plus tard, marges, chemin critique…).
- Structurer un petit projet C++ prêt pour GitHub.

> ℹ️ Le comportement exact (format d’entrée, sorties) dépend de la version du TP. Adapte la section **Utilisation** ci-dessous à ton exécutable si besoin.

## 🧱 Prérequis
- Un compilateur C++17 (GCC/Clang sur Linux/macOS, ou MinGW/WSL sur Windows).
- `make` (recommandé) pour utiliser le `Makefile` fourni.

## 🧩 Compilation

### Option A — avec `make` (recommandé)
```bash
make
```
L’exécutable sera généré dans `build/ordonnancement`.

### Option B — sans `make`
```bash
g++ -std=c++17 -O2 -Isrc src/main.cpp src/utilities.cpp -o ordonnancement
```

## ▶️ Exécution
Cas typiques (adapte selon ton TP) :

```bash
# 1) Exécution simple sans argument
./build/ordonnancement

# 2) Avec un fichier d’entrée (si ton main le supporte)
./build/ordonnancement data/taches.txt

# 3) Sous Windows (PowerShell) après compilation
.uild\ordonnancement.exe
```

## 📂 Arborescence
```
.
├── src/
│   ├── main.cpp
│   ├── utilities.cpp
│   └── utilities.h
├── Makefile
└── README.md
```

## 🧪 Données d’exemple (optionnel)
Si ton programme lit un fichier de tâches, ajoute un dossier `data/` avec un exemple, et précise le **format attendu** dans ce README (ex. : `id;duree;pred1,pred2,...`).

## 📝 Licence
Tu peux ajouter une licence (ex. MIT) si tu souhaites autoriser la réutilisation.
