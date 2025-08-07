#!/bin/bash

set_date_in_file() {
  target_file="$1"
  parent_file="$2"
  workindir="$3"
  current_filename="$(basename "$target_file")"
  current_date=$(date +%Y-%m-%d_%H-%M-%S)

  if [[ ! -f "$parent_file" ]]; then
    echo "❌  Archivo no encontrado: $parent_file"
    return
  fi

  # 1. Reemplazar si ya tiene ?date_ con nueva fecha
  sed -i -E "s|${current_filename}\?date_[0-9]{4}-[0-9]{2}-[0-9]{2}_[0-9]{2}-[0-9]{2}-[0-9]{2}|${current_filename}?date_${current_date}|g" "$parent_file"

  # 2. Si no tiene ?date_, agregarlo
  grep -q "${current_filename}" "$parent_file" && \
    ! grep -q "${current_filename}\?date_" "$parent_file" && \
    sed -i -E "s|${current_filename}|${current_filename}?date_${current_date}|g" "$parent_file"
}
