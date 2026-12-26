#!/bin/bash

# Sprawdzenie, czy podano argument (ścieżkę do katalogu)
if [ $# -ne 1 ]; then
  echo "Użycie: $0 <ścieżka do katalogu>"
  exit 1
fi

# Przypisanie ścieżki do katalogu z argumentu
DIR="$1"

# Sprawdzenie, czy podana ścieżka jest katalogiem
if [ ! -d "$DIR" ]; then
  echo "Błąd: $DIR nie jest katalogiem"
  exit 1
fi

# Funkcja do sprawdzania powtarzających się słów w linii
check_line() {
  local line="$1"
  local file_path="$2"

  # Tworzenie tablicy dla słów
  declare -A word_count

  # Iteracja przez słowa w linii
  read -ra words <<< "$line"
  for word in "${words[@]}"; do
    ((word_count["$word"]++))
  done

  # Sprawdzenie, czy jakieś słowo się powtarza
  repeated_words=()
  for word in "${!word_count[@]}"; do
    if [ "${word_count[$word]}" -gt 1 ]; then
      repeated_words+=("$word")
    fi
  done

  # Jeśli znaleziono powtarzające się słowa, wypisz wynik
  if [ ${#repeated_words[@]} -gt 0 ]; then
    echo "$file_path ${repeated_words[*]}: $line"
  fi
}

# Znajdowanie plików i iteracja przez każdy plik regularny
find "$DIR" -type f | while read -r file; do
  while IFS= read -r line || [ -n "$line" ]; do
    line=${line%$'\r'}
    check_line "$line" "$file"
  done < "$file"
done
