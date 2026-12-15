#!/usr/bin/env bash
# File: guessinggame.sh
# Jeu : devinez le nombre de fichiers du répertoire actuel

# Compte les fichiers du répertoire actuel
count_files() {
  ls -1 | wc -l
}

# Vérifie que la saisie est un entier positif
is_number() {
  [[ $1 =~ ^[0-9]+$ ]]
}

total=$(count_files)
guess=""

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
  read -p "Votre réponse : " guess

  if ! is_number "$guess"
  then
    echo "Veuillez entrer un nombre entier."
  elif [[ $guess -lt $total ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ $guess -gt $total ]]
  then
    echo "Trop haut ! Essayez encore."
  else
    echo "Félicitations ! Il y a bien $total fichiers."
    break
  fi
done
