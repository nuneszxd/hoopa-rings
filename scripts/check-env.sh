#!/bin/bash

set -euo pipefail

echo "Verificando dependencias..."

DEPENDENCIAS=("git" "docker" "node" "sqlite3" "python")
ERRO=0

checar_ferramenta() {
    local nome="$1"
    local cmd="$1"

    # Fallback caso o sistema use python3 em vez de python
    if [ "$nome" = "python" ] && ! command -v python >/dev/null 2>&1; then
        cmd="python3"
    fi

    if command -v "$cmd" >/dev/null 2>&1; then
        local versao
        versao=$("$cmd" --version </dev/null 2>&1 | head -n 1 || true)
        echo "OK $nome $versao"
    else
        echo "FALTA $nome"
        return 1
    fi
}

for ferramenta in "${DEPENDENCIAS[@]}"; do
    if ! checar_ferramenta "$ferramenta"; then
        ERRO=1
    fi
done

if [ "$ERRO" -ne 0 ]; then
    exit 1
fi