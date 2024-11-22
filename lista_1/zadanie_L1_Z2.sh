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
    # Odczyt pliku - rozdzielenie słów, ale ignorowanie białych znaków i niealfabetycznych znaków
    tr -cs '[:alpha:]' '[\n*]' < "$file" | grep -E '[[:alpha:]]+' | awk '{print "\"" $0 "\""}'
    # Dodanie pustej linii po każdym pliku
    echo
# Wypisanie wszystkiego poza dodawanymi pustymi liniami
done | grep -v '^$' | sort | uniq -c | sort -nr
