#!/bin/bash
# validador.sh - Valida una o varias rutas
# Autor: Dana Pacheco Cartagena
# Fecha: 2026-11-28
# Uso: ./validador.sh <ruta1> [ruta2 ...]
# Codigos: 0 exito, 1 no existe, 2 uso incorrecto,
# 3 sin lectura, 4 tipo desconocido

set -euo pipefail

uso() {
    echo "Uso: $0 <ruta1> [ruta2 ...]" >&2
    exit 2
}

[[ $# -ge 1 ]] || uso

PEOR=0

for RUTA in "$@"; do
    echo "=== Revisando: $RUTA ==="

    CODIGO=0

    if [[ -L "$RUTA" ]]; then
        echo "Es enlace simbolico: $RUTA"
        ls -l "$RUTA"

    elif [[ ! -e "$RUTA" ]]; then
        echo "No existe: $RUTA" >&2
        CODIGO=1

    elif [[ -d "$RUTA" ]]; then
        echo "Es directorio: $RUTA"
        ls -ld "$RUTA"

    elif [[ -f "$RUTA" ]]; then
        echo "Es archivo regular: $RUTA"

        if [[ ! -r "$RUTA" ]]; then
            echo "Sin permiso de lectura: $RUTA" >&2
            CODIGO=3
        else
            ls -l "$RUTA"
            wc -l "$RUTA"
            [[ -s "$RUTA" ]] || echo "(archivo vacio)"
        fi

    else
        echo "Tipo desconocido: $RUTA" >&2
        CODIGO=4
    fi

    if [[ "$CODIGO" -gt "$PEOR" ]]; then
        PEOR="$CODIGO"
    fi
done

echo "Peor codigo encontrado: $PEOR"
exit "$PEOR"

