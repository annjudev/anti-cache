#!/bin/bash

function remove_cache() {
  workindir=$1 # Primero argumento: directorio de trabajo
  modified_files=$(git -C "$workindir" diff --name-only)
  number_modified_files=$(echo "$modified_files" | wc -l)

  if [ -z "$modified_files" ]; then
    echo "No hay archivos modificados."
    return
  else
    echo -e "\nSe encontraron ${number_modified_files} archivos modificados.\n¿Quieres eliminar el caché?\n"
    read -p "Elige una opción (s/n) [s]: " choice
    choice=${choice:-s}

    if [ "$choice" == "s" ]; then
      for file in $modified_files; do
        filename=$(basename "$file")
        imported_file=$(grep -rl --exclude-dir=".git" "$filename" "$workindir")
        echo -e "$filename"
        echo -e "\nimportado en: $imported_file"
      done
    else
      echo "Operación cancelada."
    fi 
  fi

}