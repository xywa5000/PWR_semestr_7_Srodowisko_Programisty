#!/bin/bash

# sprawdzenie argumentow
if [ $# -eq 0 ]; then
    echo "Użycie: $0 <ścieżka do katalogu>"
    exit 1
fi

dir=$1

# czy podano katalog
if [ ! -d "$dir" ]; then
    echo "Podana ścieżka nie jest katalogiem"
    exit 1
fi

# funkcja wlasciwa
find "$dir" -type f
