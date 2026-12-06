# TP01 · Fondements du système Linux

Compte rendu et fichiers du **TP01** du module *Systèmes d’exploitation et Unix*, réalisé à l’**ENSA Khouribga** (filière IID1 · Ingénierie Digitale, 1re année cycle ingénieur).

| | |
|---|---|
| **Réalisé par** | Youssef Bouyzourn |
| **Encadrantes** |Pr. Ourdou & Pr. MAFTOUH |
| **Environnement** | Kali Linux · zsh et Bash |
| **Date** | 17 novembre 2026 |

## Objectif

Prendre en main la ligne de commande Linux à travers un petit projet d’analyse de données de capteurs :

- naviguer et organiser des fichiers (`pwd`, `mkdir`, `cp`, `cd`, `mv`, `chmod`, `head`, `tail`, `wc`) ;
- chercher dans les fichiers (`grep`, `find`, `ls -l`, `rmdir`) ;
- utiliser les tubes et les redirections (`|`, `>`, `>>`) ;
- automatiser l’analyse avec un script Bash.

## Structure du projet

```
TP01
├── archive
│   ├── journal_initial.log
│   └── lecture.txt
├── commandes.txt
├── compte_rendu.txt
├── data
│   ├── journal.log
│   └── mesures.csv
├── resultats
│   ├── erreurs_script.txt
│   ├── erreurs.txt
│   ├── nb_erreurs_script.txt
│   ├── nb_erreurs.txt
│   ├── suivi.txt
│   └── valeurs_na.txt
└── scripts
    └── analyse.sh
```

| Dossier / fichier | Contenu |
|---|---|
| `data/` | Données de départ : `mesures.csv` (12 observations de capteurs) et `journal.log` (journal de collecte, 6 lignes) |
| `resultats/` | Résultats des commandes faites à la main (exercices 2 et 3) et par le script (exercice 4) |
| `archive/` | Copie initiale du journal et fichier `lecture.txt` (droits `640`) |
| `scripts/` | Script Bash `analyse.sh` |
| `commandes.txt` | Les commandes utilisées pendant le TP |
| `compte_rendu.txt` | Compte rendu en texte brut |

## Le script `analyse.sh`

Le script refait l’analyse de l’exercice 3 : il extrait les lignes contenant « erreur » (sans tenir compte de la casse), compte ces lignes, enregistre les deux résultats et affiche le nombre.

```bash
#!/bin/bash
FICHIER="data/journal.log"
echo "Fichier source : $FICHIER"
grep -i "erreur" "$FICHIER" > resultats/erreurs_script.txt
grep -ic "erreur" "$FICHIER" > resultats/nb_erreurs_script.txt
cat resultats/nb_erreurs_script.txt
```

### Utilisation

Les chemins sont relatifs : le script doit être lancé **depuis le dossier `TP01`**.

```bash
cd TP01
chmod +x scripts/analyse.sh      # une seule fois : droit d'exécution
./scripts/analyse.sh
```

Sortie attendue :

```
Fichier source : data/journal.log
3
```

### Vérification

Les résultats du script sont identiques à ceux obtenus à la main (`diff` n’affiche rien) :

```bash
diff resultats/erreurs.txt resultats/erreurs_script.txt
diff resultats/nb_erreurs.txt resultats/nb_erreurs_script.txt
```

## Quelques commandes clés du TP

```bash
# Créer l'arborescence
mkdir -p TP01/{data,resultats,archive,scripts}

# Lignes contenant « erreur » (majuscules ou minuscules)
grep -i "erreur" data/journal.log

# Compter les lignes d'erreur et enregistrer le nombre
grep -i "erreur" data/journal.log | wc -l > resultats/nb_erreurs.txt

# Valeurs NA avec leur numéro de ligne
grep -n "NA" data/mesures.csv > resultats/valeurs_na.txt

# Retrouver les fichiers .csv
find . -type f -name "*.csv"

# Droits : propriétaire rw, groupe r, autres rien
chmod 640 archive/lecture.txt
```

## Résultats principaux

- `mesures.csv` : 13 lignes dont l’en-tête, soit **12 observations**.
- `journal.log` : **3 lignes sur 6** contiennent « erreur » (4 occurrences du mot, car la ligne `08:05` le contient deux fois).
- Valeurs `NA` dans `mesures.csv` : lignes **6** et **10**.

## Notes

- Le TP a été fait avec un compte ordinaire (sans `sudo`).
- Les scripts sont écrits pour Bash ; le shell de tous les jours est zsh.
- Le rapport détaillé (PDF) explique, pour chaque question, la commande utilisée, ce que fait le système derrière, et le résultat obtenu.

## Auteur

**Youssef Bouyzourn** · IID1 · ENSA Khouribga · Université Sultan Moulay Slimane
