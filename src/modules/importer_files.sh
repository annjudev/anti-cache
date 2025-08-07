#!/bin/bash

source ./src/modules/set_date_in_file.sh

importer_files() {
  modified_files=$1 # Primer argumento: archivos modificados
  workindir=$2      # Segundo argumento: directorio de trabajo

  for file in $modified_files; do
    filename_imported=$(basename "$file")
    parent_files=$(grep -rl --exclude-dir=".git" "$filename_imported" "$workindir")

    for parent_file in $parent_files; do
      if [ -f "$parent_file" ]; then
        # Corregido: pasar parent_file, no parent_files
        set_date_in_file "$file" "$parent_file" "$workindir"
      fi
    done
  done
}
