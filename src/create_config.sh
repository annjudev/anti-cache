#!/bin/bash

function create_config() {
  read -p "Establecer ${WORKDIR} como directorio de trabajo? (s/n): " choice

  if [ "$choice" == "s" ]; then
    echo WORKDIR=${WORKDIR} > "./.${APP_NAME_LOWERCASE}.sh"
    echo "Directorio de trabajo establecido en ${WORKDIR}"
  else
    echo "Operación cancelada"
  fi
}