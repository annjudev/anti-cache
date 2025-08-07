#!/bin/bash

source configuration.sh
source ./src/create_config.sh
source ./src/remove_cache.sh

function init() {
  is_configured="./.${APP_NAME_LOWERCASE}.sh"
  
  if [ -f "$is_configured" ]; then
    source "$is_configured"

    echo -e "$(ls $WORKDIR)\n"
    read -p "Selecciona una opción: " choice

    if [ -z "$choice" ]; then
      echo "No se ha seleccionado ninguna opción."
      return
    fi

    current_workdir="${WORKDIR}/${choice}"
    if [ -d "$current_workdir" ]; then
      cd "$current_workdir"
      remove_cache "$current_workdir"

    else
      echo -e "Directorio no encontrado:\n${current_workdir}"
    fi

    return
  else
    created_config=$(create_config)
    if [ "${created_config}" == "true" ]; then
      echo "Configuración creada correctamente."
      init
    else
      echo "No se ha creado la configuración. Saliendo..."
    fi
  fi
}

init