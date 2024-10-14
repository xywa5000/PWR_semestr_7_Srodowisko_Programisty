#!/bin/bash

# Sprawdzenie argumentów
if [ $# -ne 1 ]; then
    echo "Użycie: $0 <ścieżka do katalogu>"
    exit 1
fi

# Czy podano katalog
if [ ! -d "$1" ]; then
    echo "Błąd: $1 nie jest katalogiem"
    exit 1
fi

# Znajdowanie wszystkich plików tekstowych (regularnych plików)
find "$1" -type f | while read -r file; do
    # Dla każdego pliku przechodzimy przez każdą linię
    while IFS= read -r line; do
        # Zamiana wszystkich znaków nie będących literami na spacje, aby poprawnie rozdzielić słowa
        words=$(echo "$line" | tr -cs '[:alnum:]' '[\n*]')
        
        # Sprawdzamy, czy każde słowo występuje więcej niż raz w tej samej linii
        repeated_words=$(echo "$words" | sort | uniq -c | awk '$1 > 1 {print $2}')
        
        if [ -n "$repeated_words" ]; then
            # Jeśli są powtórzone słowa, drukujemy wiersz, nazwę pliku i powtarzające się słowa
            echo "Plik: $file"
            echo "Wiersz: $line"
            echo "Powtarzające się słowa: $repeated_words"
            echo ""
        fi
    done < "$file"
done
