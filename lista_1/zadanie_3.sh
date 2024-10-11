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

# Tymczasowy plik
temp_file=$(mktemp)

# Znajdowanie wszystkich plików  i zapis słów do pliku
find "$1" -type f | while read -r file; do
    tr -cs '[:alpha:]' '[\n*]' < "$file" | tr '[:upper:]' '[:lower:]' | sort -u | while read -r word; do
        echo "$word $file" >> "$temp_file"
    done
done

# Zliczanie
awk '{print $1}' "$temp_file" | sort | uniq -c | while read -r count word; do
    echo "$word: $count plików"
done

# Usunięcie tymczasowego pliku
rm "$temp_file"
