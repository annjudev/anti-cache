#!/bin/bash

source ./src/modules/set_date_in_file.sh

# Array para trackear archivos ya procesados y evitar loops infinitos
declare -A processed_files

importer_files() {
  modified_files=$1 # Primer argumento: archivos modificados
  workindir=$2      # Segundo argumento: directorio de trabajo
  
  # Limpiar el array de archivos procesados al inicio
  unset processed_files
  declare -gA processed_files

  echo "🔄 Iniciando propagación de actualizaciones de caché..."
  
  # Procesar cada archivo modificado
  for file in $modified_files; do
    echo "📁 Procesando archivo: $(basename "$file")"
    process_file_recursively "$file" "$workindir"
  done
  
  echo "✅ Propagación completa de actualizaciones de caché finalizada."
}

process_file_recursively() {
  local target_file=$1
  local workindir=$2
  local filename_imported=$(basename "$target_file")
  local depth=${3:-0}  # Profundidad para debugging y control
  
  # Limitar profundidad para evitar recursiones excesivas
  if [ $depth -gt 10 ]; then
    echo "⚠️  Profundidad máxima alcanzada para: $(basename "$target_file")"
    return
  fi
  
  # Si ya procesamos este archivo, no lo volvemos a procesar (evita loops)
  if [[ ${processed_files[$target_file]+_} ]]; then
    return
  fi
  
  # Marcar como procesado
  processed_files[$target_file]=1
  
  # Buscar archivos que importan el archivo actual
  local parent_files=$(grep -rl --exclude-dir=".git" --exclude-dir="node_modules" --exclude-dir=".vscode" "$filename_imported" "$workindir" 2>/dev/null)
  local files_updated=()
  local indent=""
  
  # Crear indentación visual basada en profundidad
  for ((i=0; i<depth; i++)); do
    indent+="  "
  done

  if [ -z "$parent_files" ]; then
    echo "${indent}📄 No se encontraron archivos que importen: $(basename "$target_file")"
    return
  fi

  for parent_file in $parent_files; do
    if [ -f "$parent_file" ] && [ "$parent_file" != "$target_file" ]; then
      # Obtener el contenido antes de la modificación
      local content_before=$(cat "$parent_file" 2>/dev/null)
      
      # Actualizar la fecha en el archivo padre
      set_date_in_file "$target_file" "$parent_file" "$workindir"
      
      # Verificar si el archivo fue realmente modificado
      local content_after=$(cat "$parent_file" 2>/dev/null)
      if [ "$content_before" != "$content_after" ]; then
        files_updated+=("$parent_file")
        echo "${indent}✅ Actualizado: $(basename "$parent_file") (importa $(basename "$target_file"))"
      else
        echo "${indent}ℹ️  Sin cambios: $(basename "$parent_file")"
      fi
    fi
  done

  # Recursivamente procesar los archivos que fueron actualizados
  for updated_file in "${files_updated[@]}"; do
    process_file_recursively "$updated_file" "$workindir" $((depth + 1))
  done
}
