#!/bin/bash

APP_NAME="ANTI-CACHE"
APP_NAME_LOWERCASE="anti-cache"
APP_VERSION="1.0.0"
APP_AUTHOR="Diego"
APP_DESCRIPTION="Anti-cache is a tool to manage cache files."
APP_LICENSE="Apache-2.0"
LEN_APP_NAME=${#APP_NAME} # Obtener la longitud del nombre de la aplicación
WORKDIR="${PWD%/*}" # Eliminar el último segmento de la ruta actual!