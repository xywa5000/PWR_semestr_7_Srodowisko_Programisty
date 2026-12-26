#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <nr_rewizji> <url_repozytorium>"
    exit 1
fi

REVISION=$1
REPO_URL=$2
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
ANALYSIS_SCRIPT="$SCRIPT_DIR/../lista_1/zadanie_L1_Z2.sh"

if [ ! -f "$ANALYSIS_SCRIPT" ]; then
    echo "ERROR: nie znaleziono $ANALYSIS_SCRIPT"
    exit 1
fi

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Pobieranie plików z SVN z rewizji $REVISION..."
if ! svn export --force -r "$REVISION" "$REPO_URL" "$TMP_DIR" > /dev/null; then
    echo "ERROR: nie pobrano plików z SVN"
    exit 1
fi

bash "$ANALYSIS_SCRIPT" "$TMP_DIR"
