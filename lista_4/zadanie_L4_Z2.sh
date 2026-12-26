#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Użycie: $0 <r_1> <r_2> <url_svn_katalogu>"
    exit 1
fi

r1=$1
r2=$2
svn_url=${3%/}

# Sprawdzenie poprawności zakresu rewizji
if ! [[ "$r1" =~ ^[0-9]+$ && "$r2" =~ ^[0-9]+$ ]]; then
    echo "Błąd: r_1 i r_2 muszą być liczbami całkowitymi nieujemnymi"
    exit 1
fi

if [ "$r1" -gt "$r2" ]; then
    echo "Błąd: r_1 musi być mniejsze lub równe r_2"
    exit 1
fi

repo_name=$(basename "$svn_url")
git_repo_dir="$(pwd)/$repo_name"

if [ -e "$git_repo_dir" ]; then
    echo "Błąd: Katalog $git_repo_dir już istnieje"
    exit 1
fi

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

# Pobranie listy rewizji, które zmieniały wskazany katalog w zakresie [r1, r2]
if ! svn_log_q=$(svn log -q -r "$r1:$r2" "$svn_url"); then
    echo "Błąd: Nie udało się pobrać historii SVN dla $svn_url"
    exit 1
fi

revs=$(echo "$svn_log_q" | awk '/^r[0-9]+ / { sub(/^r/, "", $1); print $1 }')

# Inicjalizacja repozytorium GIT z gałęzią master
mkdir -p "$git_repo_dir"
git -C "$git_repo_dir" init -b master > /dev/null || exit 1

for rev in $revs; do
    echo "Przetwarzanie rewizji: $rev"
    export_dir="$tmp_dir/export"
    rm -rf "$export_dir"

    if ! svn export --force -r "$rev" "$svn_url" "$export_dir" > /dev/null; then
        echo "Błąd: Nie udało się wyeksportować rewizji $rev"
        exit 1
    fi

    # Synchronizacja stanu katalogu z wykluczeniem .git, .svn oraz .gitignore
    rsync -a --delete --exclude=".git" --exclude=".svn" --exclude=".gitignore" "$export_dir/" "$git_repo_dir/" || exit 1

    # Pobranie czystego komunikatu rewizji SVN (bez nagłówka i separatorów)
    log_message=$(svn log -r "$rev" "$svn_url" | sed '1,3d;$d')

    git -C "$git_repo_dir" add --all
    if git -C "$git_repo_dir" diff --cached --quiet; then
        echo "Brak zmian plików w rewizji $rev — pominięto commit"
        continue
    fi

    if ! git -C "$git_repo_dir" commit --allow-empty-message -m "$log_message" > /dev/null; then
        echo "Błąd: Nie udało się utworzyć commita dla rewizji $rev"
        exit 1
    fi
done
