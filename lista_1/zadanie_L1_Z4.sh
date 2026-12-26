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

# Znajdowanie wszystkich plików i zapisywanie statystyk
find "$1" -type f | while read -r file; do
    tr -cs '[:alpha:]' '[\n*]' < "$file" | grep -E '[[:alpha:]]+' | sort -u | while read -r word; do
        grep -Hn "\b$word\b" "$file" | while read -r line; do
            line=${line%$'\r'}
            echo "$word: $line" >> "$temp_file"
        done
    done
done

sort "$temp_file"

# Usunięcie tymczasowego pliku
rm "$temp_file"
