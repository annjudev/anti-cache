#!/bin/bash

## La ruta se debe establecer si estuviera desde el init.sh
source ./src/modules/importer_files.sh
source ./src/modules/set_date_in_file.sh

function remove_cache() {
  workindir=$1 # Primero argumento: directorio de trabajo
  modified_files=$(git -C "$workindir" diff --name-only)
  number_modified_files=$(echo "$modified_files" | wc -l)

  if [ -z "$modified_files" ]; then
    echo "✅ No hay archivos modificados."
    return
  else
    echo -e "\n📊 Se encontraron ${number_modified_files} archivos modificados:"
    echo "$modified_files" | sed 's/^/  📄 /'
    echo -e "\n🔧 ¿Quieres eliminar el caché de estos archivos y propagar los cambios?"
    echo "   Esto actualizará las fechas en todos los archivos que los importan."
    read -p "Elige una opción (s/n) [s]: " choice
    choice=${choice:-s}

    if [ "$choice" == "s" ]; then
      echo ""
      importer_files "$modified_files" "$workindir"
      echo -e "\n🎉 Proceso de eliminación de caché completado."
    else
      echo "❌ Operación cancelada."
    fi 
  fi

}