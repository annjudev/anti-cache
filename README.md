# Micro Curso de Shell Scripting (Bash/Zsh)

## Índice

1. [Introducción](#introducción)
2. [Variables](#variables)
3. [Tipos de Datos](#tipos-de-datos)
4. [Operadores](#operadores)
5. [Estructuras de Control](#estructuras-de-control)
6. [Bucles](#bucles)
7. [Funciones](#funciones)
8. [Parámetros y Argumentos](#parámetros-y-argumentos)
9. [Manipulación de Strings](#manipulación-de-strings)
10. [Arrays](#arrays)
11. [Redirección y Pipes](#redirección-y-pipes)
12. [Comandos Útiles](#comandos-útiles)
13. [Ejemplos Prácticos](#ejemplos-prácticos)

## Introducción

Shell scripting es una poderosa herramienta para automatizar tareas en sistemas Unix/Linux. Los shells más comunes son Bash y Zsh.

```bash
#!/bin/bash
# Shebang: indica qué intérprete usar
```

## Variables

### Declaración y Asignación

```bash
# Declaración básica (sin espacios alrededor del =)
nombre="Juan"
edad=25
directorio="/home/usuario"

# Variables del sistema
echo $HOME    # Directorio home del usuario
echo $USER    # Nombre del usuario actual
echo $PATH    # Rutas de ejecutables
echo $$       # PID del proceso actual
echo $?       # Código de salida del último comando
```

### Uso de Variables

```bash
# Acceso a variables
echo $nombre
echo ${nombre}    # Forma explícita (recomendada)

# Concatenación
mensaje="Hola ${nombre}, tienes ${edad} años"
echo $mensaje
```

### Variables de Solo Lectura

```bash
readonly PI=3.14159
declare -r CONSTANTE="valor"
```

## Tipos de Datos

En shell, todo son strings por defecto, pero se pueden tratar como diferentes tipos:

### String (Cadenas)

```bash
texto="Hola mundo"
texto_con_espacios="Esto es un texto largo"
texto_vacio=""
```

### Números

```bash
# Enteros
numero=42
suma=$((5 + 3))
resultado=$((numero * 2))

# Operaciones aritméticas
echo $((10 + 5))    # 15
echo $((10 - 5))    # 5
echo $((10 * 5))    # 50
echo $((10 / 5))    # 2
echo $((10 % 3))    # 1 (módulo)
```

### Booleanos

```bash
# No hay tipo boolean nativo, se usan 0 (true) y 1 (false)
verdadero=0
falso=1

# O strings
activo="true"
inactivo="false"
```

## Operadores

### Operadores de Comparación

```bash
# Para números
-eq    # igual
-ne    # no igual
-lt    # menor que
-le    # menor o igual
-gt    # mayor que
-ge    # mayor o igual

# Para strings
=      # igual
!=     # no igual
-z     # string vacío
-n     # string no vacío

# Ejemplos
if [ $edad -gt 18 ]; then
    echo "Mayor de edad"
fi

if [ "$nombre" = "Juan" ]; then
    echo "Hola Juan"
fi
```

### Operadores Lógicos

```bash
&&     # AND
||     # OR
!      # NOT

# Ejemplos
if [ $edad -gt 18 ] && [ $edad -lt 65 ]; then
    echo "En edad laboral"
fi
```

### Operadores de Archivo

```bash
-f     # es un archivo regular
-d     # es un directorio
-e     # existe
-r     # es legible
-w     # es escribible
-x     # es ejecutable

# Ejemplo
if [ -f "archivo.txt" ]; then
    echo "El archivo existe"
fi
```

## Estructuras de Control

### If-Then-Else

```bash
# Estructura básica
if [ condición ]; then
    # código si verdadero
elif [ otra_condición ]; then
    # código si la otra condición es verdadera
else
    # código si todas las condiciones son falsas
fi

# Ejemplo práctico
edad=20
if [ $edad -lt 18 ]; then
    echo "Menor de edad"
elif [ $edad -lt 65 ]; then
    echo "Adulto"
else
    echo "Adulto mayor"
fi
```

### Case

```bash
opcion="2"
case $opcion in
    1)
        echo "Opción uno"
        ;;
    2)
        echo "Opción dos"
        ;;
    3|4)
        echo "Opción tres o cuatro"
        ;;
    *)
        echo "Opción no válida"
        ;;
esac
```

## Bucles

### For Loop

```bash
# Iterar sobre una lista
for item in manzana naranja plátano; do
    echo "Fruta: $item"
done

# Iterar sobre archivos
for archivo in *.txt; do
    echo "Procesando: $archivo"
done

# For con rango numérico
for i in {1..5}; do
    echo "Número: $i"
done

# For estilo C
for ((i=0; i<=10; i++)); do
    echo $i
done
```

### While Loop

```bash
contador=1
while [ $contador -le 5 ]; do
    echo "Iteración: $contador"
    contador=$((contador + 1))
done

# While infinito
while true; do
    echo "Bucle infinito - presiona Ctrl+C para salir"
    sleep 1
done
```

### Until Loop

```bash
numero=1
until [ $numero -gt 5 ]; do
    echo "Número: $numero"
    numero=$((numero + 1))
done
```

## Funciones

### Declaración y Uso

```bash
# Función simple
saludar() {
    echo "¡Hola!"
}

# Función con parámetros
saludar_persona() {
    local nombre=$1    # $1 es el primer parámetro
    local edad=$2      # $2 es el segundo parámetro
    echo "Hola $nombre, tienes $edad años"
}

# Función que retorna valor
sumar() {
    local a=$1
    local b=$2
    echo $((a + b))    # return implícito
}

# Usar las funciones
saludar
saludar_persona "Ana" 25
resultado=$(sumar 10 20)
echo "La suma es: $resultado"
```

### Variables Locales

```bash
mifuncion() {
    local variable_local="solo existe aquí"
    variable_global="existe fuera de la función"
}
```

## Parámetros y Argumentos

### Parámetros del Script

```bash
#!/bin/bash
# script.sh

echo "Nombre del script: $0"
echo "Primer argumento: $1"
echo "Segundo argumento: $2"
echo "Todos los argumentos: $@"
echo "Número de argumentos: $#"
echo "Último código de salida: $?"

# Uso: ./script.sh arg1 arg2 arg3
```

### Procesamiento de Argumentos

```bash
while getopts "hvf:" opcion; do
    case $opcion in
        h)
            echo "Ayuda del programa"
            exit 0
            ;;
        v)
            echo "Modo verbose activado"
            verbose=true
            ;;
        f)
            archivo=$OPTARG
            echo "Archivo: $archivo"
            ;;
        *)
            echo "Opción no válida"
            exit 1
            ;;
    esac
done
```

## Manipulación de Strings

### Operaciones Básicas

```bash
texto="Hola Mundo"

# Longitud
echo ${#texto}    # 10

# Subcadenas
echo ${texto:0:4}    # "Hola"
echo ${texto:5}      # "Mundo"

# Reemplazo
echo ${texto/Mundo/Planeta}    # "Hola Planeta"
echo ${texto//o/0}             # "H0la Mund0" (todas las ocurrencias)

# Mayúsculas/Minúsculas
echo ${texto^^}    # "HOLA MUNDO"
echo ${texto,,}    # "hola mundo"
```

### Manipulación Avanzada

```bash
archivo="/home/usuario/documento.txt"

# Extraer nombre del archivo
basename $archivo    # "documento.txt"

# Extraer directorio
dirname $archivo     # "/home/usuario"

# Extraer extensión
extension="${archivo##*.}"    # "txt"

# Nombre sin extensión
nombre="${archivo%.*}"        # "/home/usuario/documento"
```

## Arrays

### Arrays Indexados

```bash
# Declaración
frutas=("manzana" "naranja" "plátano")
numeros=(1 2 3 4 5)

# Acceso a elementos
echo ${frutas[0]}    # "manzana"
echo ${frutas[1]}    # "naranja"

# Todos los elementos
echo ${frutas[@]}    # todos los elementos
echo ${frutas[*]}    # todos los elementos (diferente en contexto de comillas)

# Longitud del array
echo ${#frutas[@]}   # 3

# Agregar elementos
frutas+=("kiwi")

# Iterar sobre array
for fruta in "${frutas[@]}"; do
    echo "Fruta: $fruta"
done
```

### Arrays Asociativos (solo en Bash 4+)

```bash
declare -A persona
persona["nombre"]="Juan"
persona["edad"]=30
persona["ciudad"]="Madrid"

# Acceso
echo ${persona["nombre"]}

# Todas las claves
echo ${!persona[@]}

# Todos los valores
echo ${persona[@]}

# Iterar
for clave in "${!persona[@]}"; do
    echo "$clave: ${persona[$clave]}"
done
```

## Redirección y Pipes

### Redirección

```bash
# Redirigir salida a archivo
echo "texto" > archivo.txt          # sobrescribe
echo "más texto" >> archivo.txt     # añade al final

# Redirigir errores
comando 2> errores.txt              # solo errores
comando > salida.txt 2>&1           # salida y errores
comando &> todo.txt                 # salida y errores (atajo)

# Entrada desde archivo
sort < archivo.txt

# Descartar salida
comando > /dev/null 2>&1
```

### Pipes

```bash
# Conectar comandos
ls -la | grep "txt" | wc -l

# Múltiples pipes
ps aux | grep "python" | awk '{print $2}' | head -5

# Tee (escribir a archivo Y mostrar en pantalla)
echo "mensaje" | tee archivo.txt

# Here document
cat << EOF > archivo.txt
Línea 1
Línea 2
Línea 3
EOF
```

## Comandos Útiles

### Manipulación de Texto

```bash
# grep - buscar patrones
grep "patrón" archivo.txt
grep -r "patrón" directorio/    # recursivo
grep -v "patrón" archivo.txt    # invertir (no coincidentes)

# sed - editor de stream
sed 's/viejo/nuevo/g' archivo.txt         # reemplazar
sed '1,5d' archivo.txt                    # borrar líneas 1-5
sed -n '10,20p' archivo.txt               # imprimir líneas 10-20

# awk - procesamiento de texto
awk '{print $1}' archivo.txt             # primera columna
awk -F',' '{print $2}' archivo.csv       # segunda columna (separador coma)
awk 'length > 10' archivo.txt            # líneas con más de 10 caracteres

# cut - extraer columnas
cut -d',' -f2 archivo.csv                # segunda columna
cut -c1-10 archivo.txt                   # caracteres 1-10

# sort - ordenar
sort archivo.txt
sort -n numeros.txt                      # ordenar numéricamente
sort -r archivo.txt                      # orden inverso

# uniq - eliminar duplicados
sort archivo.txt | uniq
sort archivo.txt | uniq -c               # contar ocurrencias
```

### Gestión de Archivos

```bash
# find - buscar archivos
find /ruta -name "*.txt"                 # por nombre
find /ruta -type f -size +1M             # archivos > 1MB
find /ruta -mtime -7                     # modificados en últimos 7 días

# tar - archivos comprimidos
tar -czf archivo.tar.gz directorio/     # crear
tar -xzf archivo.tar.gz                 # extraer

# Permisos
chmod +x script.sh                       # hacer ejecutable
chmod 755 archivo                        # permisos específicos
chown usuario:grupo archivo             # cambiar propietario
```

## Ejemplos Prácticos

### Script de Backup

```bash
#!/bin/bash

# Script de backup simple
ORIGEN="/home/usuario/documentos"
DESTINO="/backup"
FECHA=$(date +%Y%m%d_%H%M%S)

backup_crear() {
    if [ ! -d "$DESTINO" ]; then
        echo "Creando directorio de backup..."
        mkdir -p "$DESTINO"
    fi

    echo "Iniciando backup..."
    tar -czf "$DESTINO/backup_$FECHA.tar.gz" "$ORIGEN"

    if [ $? -eq 0 ]; then
        echo "Backup completado: backup_$FECHA.tar.gz"
    else
        echo "Error en el backup" >&2
        exit 1
    fi
}

backup_crear
```

### Monitor de Sistema

```bash
#!/bin/bash

mostrar_info() {
    echo "=== INFORMACIÓN DEL SISTEMA ==="
    echo "Fecha: $(date)"
    echo "Usuario: $USER"
    echo "Directorio actual: $PWD"
    echo ""

    echo "=== USO DE DISCO ==="
    df -h | head -5
    echo ""

    echo "=== MEMORIA ==="
    free -h
    echo ""

    echo "=== PROCESOS TOP ==="
    ps aux | head -6
}

mostrar_info
```

### Procesador de Logs

```bash
#!/bin/bash

procesar_log() {
    local archivo=$1

    if [ ! -f "$archivo" ]; then
        echo "Archivo no existe: $archivo" >&2
        return 1
    fi

    echo "=== ANÁLISIS DE LOG: $archivo ==="
    echo "Total de líneas: $(wc -l < "$archivo")"
    echo "Errores encontrados: $(grep -c "ERROR" "$archivo")"
    echo "Warnings encontrados: $(grep -c "WARN" "$archivo")"
    echo ""

    echo "=== ÚLTIMOS 10 ERRORES ==="
    grep "ERROR" "$archivo" | tail -10
}

# Uso del script
if [ $# -eq 0 ]; then
    echo "Uso: $0 archivo.log"
    exit 1
fi

procesar_log "$1"
```

### Menú Interactivo

```bash
#!/bin/bash

mostrar_menu() {
    echo "=== MENÚ PRINCIPAL ==="
    echo "1. Ver información del sistema"
    echo "2. Listar archivos"
    echo "3. Ver procesos"
    echo "4. Salir"
    echo -n "Selecciona una opción: "
}

procesar_opcion() {
    case $1 in
        1)
            uname -a
            ;;
        2)
            ls -la
            ;;
        3)
            ps aux | head -10
            ;;
        4)
            echo "¡Hasta luego!"
            exit 0
            ;;
        *)
            echo "Opción no válida"
            ;;
    esac
}

# Bucle principal
while true; do
    mostrar_menu
    read opcion
    procesar_opcion $opcion
    echo ""
    echo "Presiona Enter para continuar..."
    read
    clear
done
```

---

## Consejos y Buenas Prácticas

1. **Siempre usa comillas**: `"$variable"` en lugar de `$variable`
2. **Verifica argumentos**: Comprueba que existan antes de usarlos
3. **Maneja errores**: Usa `set -e` para salir en errores
4. **Documenta tu código**: Usa comentarios explicativos
5. **Usa funciones**: Divide el código en funciones reutilizables
6. **Valida entrada**: Verifica que los archivos existan, etc.
7. **Usa variables locales**: En funciones, usa `local`
8. **Códigos de salida**: Usa `exit 0` para éxito, `exit 1` para error

¡Este micro curso te dará una base sólida para empezar con shell scripting!
