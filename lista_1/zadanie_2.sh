#!/bin/bash

# sprawdzenie argumentow
if [ $# -ne 1 ]; then
    echo "Użycie: $0 <ścieżka do katalogu>"
    exit 1
fi

# czy podano katalog
if [ ! -d "$1" ]; then
    echo "Błąd: $1 nie jest katalogiem"
    exit 1
fi

# Znajdowanie wszystkich plików tekstowych (regularnych plików)
find "$1" -type f | while read -r file; do
    # Wyciągnięcie wszystkich słów z plików
    tr -cs '[:alpha:]' '[\n*]' < "$file" | tr '[:upper:]' '[:lower:]'
done | sort | uniq -c | sort -nr
