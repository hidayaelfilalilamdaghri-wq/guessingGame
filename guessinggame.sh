#!/usr/bin/env bash

count_files() {
  ls -1A | wc -l
}

play_game() {
  local target
  local guess=-1

  target=$(count_files)
  echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

  while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
      echo "Veuillez entrer un nombre entier valide."
    elif [[ "$guess" -lt "$target" ]]; then
      echo "Trop bas. Essayez encore."
    elif [[ "$guess" -gt "$target" ]]; then
      echo "Trop élevé. Essayez encore."
    fi
  done

  echo "Félicitations ! Il y a bien $target fichiers dans ce répertoire."
}

play_game