#!/bin/bash

function create_config() {
  read -p "Establecer ${WORKDIR} como directorio de trabajo? (s/n): [s] " choice
  choice=${choice:-s}

  if [ "$choice" == "s" ]; then
    echo WORKDIR=${WORKDIR} >> "./.${APP_NAME_LOWERCASE}.sh"
    echo USERNAME=$(whoami) >> "./.${APP_NAME_LOWERCASE}.sh"
    echo MACHINE=$(hostname) >> "./.${APP_NAME_LOWERCASE}.sh"
    echo APP_VERSION=${APP_VERSION} >> "./.${APP_NAME_LOWERCASE}.sh"

    echo "true"
  else
    echo "Operación cancelada"
  fi
}