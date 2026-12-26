## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 4.

## Zadania

### Zadanie 1.

Praca zespołowa w grupowym repozytorium GIT (system *Gitolite*) — odpowiednik zadania 1. z listy 3., z użyciem gałęzi i tagów w Gicie.

Wymagane kroki w sprawozdaniu statycznym (`tmux` / `stterm`):
- przejrzenie historii repozytorium (`git log --all --graph --decorate`) oraz tagu wzorcowego (`git show s999`),
- utworzenie własnej gałęzi, implementacja modułu, synchronizacja z główną gałęzią, scalenie i wypchnięcie tagów (`git push --tags`),
- sklonowanie repozytorium do nowego katalogu, przełączenie na własny tag (`git checkout <tag>`), `git show <tag>`, kompilacja `make`, uruchomienie programu oraz `git log --all --graph --decorate`.

### Zadanie 2.

Skrypt [zadanie_L4_Z2.sh](zadanie_L4_Z2.sh) konwertuje historię wybranego katalogu z repozytorium SVN w zakresie rewizji `[r_1, r_2]` na repozytorium GIT (z pojedynczą gałęzią `master`), zachowując stan plików (z wykluczeniem `.git`, `.svn`, `.gitignore`) oraz oryginalne komunikaty rewizji SVN.

#### Uruchomienie

```bash
./zadanie_L4_Z2.sh 15 21 https://repo.cs.pwr.edu.pl/info/SP-20-21/l3/
```

Skrypt utworzy w bieżącym katalogu repozytorium GIT o nazwie `l3`. Weryfikacja zgodnie z instrukcją:

```bash
cd l3
git log --stat
git log --stat | grep -v '^commit ' | grep -v '^Author: ' | grep -v '^Date: '
```
