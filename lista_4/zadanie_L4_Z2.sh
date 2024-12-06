#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 3 ]; then
    echo "Użycie: $0 <r_1> <r_2> <url_svn_katalogu>"
    exit 1
fi

# Pobranie argumentów
r1=$1          # Pierwsza rewizja SVN
r2=$2          # Ostatnia rewizja SVN
svn_url=$3     # URL katalogu SVN
base_name=$(basename "$svn_url")

svn_repo_dir=$(pwd)/$base_name
git_repo_dir=$(pwd)/"git_repo"
main_dir=$(pwd)

svn_repo_short=$base_name
git_repo_short="git_repo"

# Sprawdzenie poprawności zakresu rewizji
if [ "$r1" -gt "$r2" ]; then
    echo "Błąd: r_1 musi być mniejsze lub równe r_2"
    exit 1
fi

# Tworzenie folderu na repozytorium GIT
if [ -d "$git_repo_dir" ]; then
    echo "Błąd: Katalog $git_repo_dir już istnieje"
    exit 1
fi

# Tworzenie repozytorium GIT
mkdir "$git_repo_dir"
cd "$git_repo_dir" || { echo "Błąd: Nie można przejść do katalogu $git_repo_dir"; exit 1; }
git init > /dev/null

# Pętla przechodząca po wszystkich podanych rewizjach
for ((rev=r1; rev<=r2; rev++)); do

    cd $main_dir
    rm -r $svn_repo_short/ > /dev/null 2>&1

    echo "Przetwarzanie rewizji: $rev"
    if ! svn export --force -r $rev "$svn_url" "$svn_repo_short" > /dev/null 2>&1; then
        echo "Błąd: Nie udało się wyeksportować rewizji $rev"
        continue
    fi

    # Synchronizacja SVN z GIT
    rsync -acv --delete --exclude=".git/" $svn_repo_short/ $git_repo_short/ > /dev/null

    # Pobieranie i edycja wiadomości z commita w SVN
    log_message=$(svn log -r $rev "$svn_url" 2>/dev/null)
    if [ -z "$log_message" ]; then
        log_message="Brak wiadomości dla rewizji $rev"
    fi
    log_message=$(echo "$log_message" | sed 's/\([[:space:]]*\)-\{6,\}[[:space:]]*/\n/g')

    cd $git_repo_dir

    # Zatwierdzanie zmian w GIT
    git add --all
    git add -u
    git status

    if ! git commit -m "[SVN $rev] $log_message" > /dev/null; then
        echo -e "Brak zmian w rewizji $rev \n"
        continue
    fi

done

exit 0
