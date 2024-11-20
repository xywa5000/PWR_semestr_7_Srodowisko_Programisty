#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: ./zadanie_L3_Z3.sh <nr_rewizji> <url_repozytorium>"
    exit 1
fi

REVISION=$1
REPO_URL=$2
TMP_DIR="./tmp_svn_repo"

# Ścieżka do skryptu do zadania 3. z listy 1.
ANALYSIS_SCRIPT="./zadanie_L1_Z3.sh"

if [ ! -f "$ANALYSIS_SCRIPT" ]; then
    echo "ERROR: nie znaleiono $ANALYSIS_SCRIPT"
    exit 1
fi

if [ -d "$TMP_DIR" ]; then
    rm -rf "$TMP_DIR"
fi
mkdir "$TMP_DIR"

echo "Pobieranie plików z SVN z rewizji $REVISION..."
svn checkout -r $REVISION "$REPO_URL" "$TMP_DIR" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: nie pobrano plikow z SVN"
    exit 1
fi

"$ANALYSIS_SCRIPT" "$TMP_DIR"

rm -rf "$TMP_DIR"
