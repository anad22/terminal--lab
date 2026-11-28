#!/bin/bash
# info-sistema.sh - Reporte del sistema con opciones -u, -d y -h
# Autor: Dana Pacheco Cartagena
# Fecha: 2026-11 -28
# Uso: ./info-sistema.sh [-u] [-d] [-h]
# Codigos de salida: 0 exito, 2 uso incorrecto

set -euo pipefail

uso() {
    echo "Uso: $0 [-u] [-d] [-h]"
    echo "Sin argumentos: resumen general del sistema"
    echo "-u: datos del usuario"
    echo "-d: uso de disco"
    echo "-h: muestra esta ayuda"
}

if [[ $# -eq 0 ]]; then
    echo "=== Sistema ==="
    uname -a
    head -n 5 /etc/os-release
    uptime -p
    free -h | head -n 2
    exit 0
fi

for OPCION in "$@"; do
    case "$OPCION" in
        -u)
            echo "=== Usuario ==="
            whoami
            id
            groups
            ;;
        -d)
            echo "=== Disco ==="
            df -h | head -n 10
            du -sh . 2>/dev/null || true
            ;;
        -h)
            uso
            exit 0
            ;;
        *)
            echo "Opcion invalida: $OPCION" >&2
            uso >&2
            exit 2
            ;;
    esac
done

exit 0


