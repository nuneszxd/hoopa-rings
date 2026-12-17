#!/bin/bash

set -euo pipefail

echo "Verificando dependencias..."

echo "[1/5] Git"
if git -v &> /dev/null; then
    echo "Git instalado! Versão: $(git --version)"
else
    echo "Ambiente não possui Git"
fi

echo "[2/5] Node"

if node -v &> /dev/null; then
    echo "Node instalado! Versão: $(node --version)"
else
    echo "Ambiente não possui Node"
fi

echo "[3/5] python"

if python --version &> /dev/null; then
    echo "python instalado! Versão: $(python --version)"
else
    echo "Ambiente não possui python"
fi

echo "[4/5] Docker"

if docker -v &> /dev/null; then
    echo "docker instalado! Versão: $(docker --version)"
else
    echo "Ambiente não possui docker"
fi

echo "[5/5] Sqlite"

if sqlite3 -v &> /dev/null; then
    echo "sqlite3 instalado! Versão: $(sqlite3 --version)"
else
    echo "Ambiente não possui sqlite3"
fi

DEPENDENCIAS=("git" "docker" "node" "sqlite3" "python")

for ferramenta in "${DEPENDENCIAS[@]}"; do
    if command -v "$ferramenta" &> /dev/null; then
        echo "[OK] $ferramenta ecntrado"
        "$ferramenta" --version

    else
        echo "[ERRO] $ferramenta não encotrado!"
        ERRO=1
    fi
done

if [ "$ERRO" -ne 0 ]; then
    echo "Algumas dependencias estão faltando"
    exit 1
fi

echo "Todas as dependencias estão disponives"
exit 0