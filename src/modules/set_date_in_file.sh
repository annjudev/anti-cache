#!/bin/bash

set_date_in_file() {
  target_file="$1"
  parent_file="$2"
  workindir="$3"
  current_filename="$(basename "$target_file")"
  current_date=$(date +%Y-%m-%d_%H-%M-%S)

  if [[ ! -f "$parent_file" ]]; then
    echo "❌  Archivo no encontrado: $parent_file"
    return 1
  fi

  # Verificar que el archivo contenga realmente el filename antes de procesar
  if ! grep -q "$current_filename" "$parent_file"; then
    return 0  # No es un error, simplemente no contiene el archivo
  fi

  # 1. Reemplazar si ya tiene ?date_ con nueva fecha
  if grep -q "${current_filename}?date_" "$parent_file"; then
    sed -i -E "s|${current_filename}\?date_[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{2}-[0-9]{2}-[0-9]{2}|${current_filename}?date_${current_date}|g" "$parent_file"
    return $?
  fi

  # 2. Si no tiene ?date_, agregarlo (solo si no es una línea de comentario)
  if grep -q "$current_filename" "$parent_file" && ! grep -q "^[[:space:]]*#.*$current_filename" "$parent_file"; then
    # Evitar agregar date a líneas que ya son comentarios o contienen URLs completas
    sed -i -E "s|([^#]*[\"']?)${current_filename}([\"']?)([^?]*)|\\1${current_filename}?date_${current_date}\\2\\3|g" "$parent_file"
    return $?x
  fi

  return 0
}
