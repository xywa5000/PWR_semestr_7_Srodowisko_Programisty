#!/bin/bash

# Sprawdzenie, czy podano odpowiednią liczbę argumentów
if [ $# -ne 1 ]; then
    echo "Użycie: $0 <ścieżka do katalogu>"
    exit 1
fi

# Przypisanie argumentów do zmiennych
dir_path=$1
old_char="a"
new_char="A"

# Sprawdzenie, czy podana ścieżka to katalog
if [ ! -d "$dir_path" ]; then
    echo "Błąd: $dir_path nie jest katalogiem"
    exit 1
fi

# Znalezienie wszystkich regularnych plików w katalogu i ich podmiana
find "$dir_path" -type f | while read -r file; do
    # Użycie komendy sed do podmiany znaku w miejscu (in-place)
    sed -i "s/$old_char/$new_char/g" "$file"
    echo "Zastąpiono '$old_char' znakiem '$new_char' w pliku: $file"
done
