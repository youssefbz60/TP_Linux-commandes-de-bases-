#!/bin/bash

# le fichier utiliser est : data/journal.log
FICHIER=data/journal.log
echo "Fichier source : $FICHIER"

# Extraire tout les lignes contenant "erreur" (insensible a la case)
grep -i "erreur" "$FICHIER" > resultats/erreurs_script.txt

# compter et enregidtrer uniquement le nombre
grep -ic "erreur" "$FICHIER" > resultats/nb_erreurs_script.txt

# Afficher le nombre a l'ecran 
cat resultats/nb_erreurs_script.txt
