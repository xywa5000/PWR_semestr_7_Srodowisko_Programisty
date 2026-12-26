## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 2.

## Zadania

### Zadanie 1.

Celem zadania jest stworzenie konfliktu za pomocą dwóch kopii roboczych, a następnie rozwiązanie go ręcznie.

1. Tworzymy dwie kopie robocze tego samego repozytorium:

    ```bash
    cd copy_1 && svn checkout https://repo.cs.pwr.edu.pl/student_index
    cd ../copy_2 && svn checkout https://repo.cs.pwr.edu.pl/student_index
    ```

2. W pierwszej kopii tworzymy plik *plik.txt* i zatwierdzamy zmiany:

    ```bash
    # w katalogu copy_1/student_index
    echo "Linia początkowa" > plik.txt
    svn add plik.txt
    svn commit -m "Dodanie pliku tekstowego"
    ```

3. Synchronizujemy drugą kopię i wprowadzamy zmiany w *plik.txt*:

    ```bash
    # w katalogu copy_2/student_index
    svn update
    echo "Zmiana w kopii 2" >> plik.txt
    svn commit -m "Zmiana w kopii 2"
    ```

4. Zmieniamy (bez synchronizowania!) *plik.txt* w pierwszej kopii i wywołujemy konflikt (wybierając `p` – `postpone`):

    ```bash
    # w katalogu copy_1/student_index
    echo "Zmiana w kopii 1" >> plik.txt
    svn update # wykrycie konfliktu -> wybieramy 'p' (postpone)
    ls -la
    cat plik.txt
    ```

5. Rozwiązanie konfliktu:

    SVN automatycznie utworzy trzy pliki pomocnicze:

    - `plik.txt.rOLDREV`,
    - `plik.txt.rNEWREV`,
    - `plik.txt.mine`.

    Aby ręcznie rozwiązać konflikt, edytujemy *plik.txt* usuwając znaczniki konfliktu (`<<<<<<<`, `=======`, `>>>>>>>`), a następnie oznaczamy konflikt jako rozwiązany i zatwierdzamy zmiany:

    ```bash
    svn resolve --accept=working plik.txt
    ls -la       # pliki pomocnicze znikają
    cat plik.txt
    svn commit -m "Ręczne rozwiązanie konfliktu"
    svn log -v
    ```

### Zadanie 2.

Celem zadania jest zademonstrowanie działania mechanizmu *sparse directories* z różnymi parametrami `--set-depth`. Potrzebne będzie drzewo folderów z wieloma poziomami i plikami na różnych poziomach — można wykorzystać strukturę z pierwszej listy.

1. Pobranie pustego katalogu głównego repozytorium:

    ```bash
    svn checkout --depth empty https://repo.cs.pwr.edu.pl/student_index
    cd student_index
    # lub na istniejącej kopii roboczej:
    svn update --set-depth empty .
    ```

2. Pobranie tylko bezpośrednich dzieci (plików i pustych podfolderów) katalogu *projekt*:

    ```bash
    svn update --set-depth immediates projekt
    tree projekt
    ```

3. Pobranie wszystkich plików i podfolderów wewnątrz *projekt/folder_2*:

    ```bash
    svn update --set-depth infinity projekt/folder_2
    tree projekt
    ```

4. Pobranie *projekt/folder_3* i plików w nim zawartych, bez podfolderów:

    ```bash
    svn update --set-depth files projekt/folder_3
    tree projekt
    ```

5. Zmiana głębokości pobranego wcześniej katalogu (np. rozwinięcie *projekt/folder_1* do pełnej zawartości) oraz sprawdzenie historii:

    ```bash
    svn update --set-depth infinity projekt/folder_1
    tree projekt
    svn log -v projekt
    ```

### Zadanie 3.

Celem zadania jest pokazanie wpływu ustawienia i usunięcia własności `svn:executable` na uprawnienia do wykonywania przykładowego skryptu *skrypt.sh*.

1. Tworzenie przykładowego skryptu:

    ```bash
    echo '#!/bin/bash' > skrypt.sh
    echo 'echo "To jest test skryptu."' >> skrypt.sh
    svn add skrypt.sh
    svn commit -m "Dodanie skryptu"
    ls -l skrypt.sh
    ```

2. Ustawienie własności **svn:executable** i sprawdzenie uprawnień:

    ```bash
    svn propset svn:executable on skrypt.sh
    svn commit -m "Ustawienie svn:executable na skrypcie"
    svn proplist skrypt.sh
    ls -l skrypt.sh
    ```

3. Usunięcie własności **svn:executable** i sprawdzenie uprawnień:

    ```bash
    svn propdel svn:executable skrypt.sh
    svn commit -m "Usunięcie svn:executable ze skryptu"
    svn proplist skrypt.sh
    ls -l skrypt.sh
    svn log -v skrypt.sh
    ```

> **Uwaga (WSL):** Jeśli repozytorium znajduje się na montowaniu systemu plików Windows (`/mnt/c/...`), `ls -l` może zawsze wyświetlać uprawnienia `-rwxrwxrwx`. Rzeczywisty wpływ `svn:executable` na bit `x` najlepiej sprawdzać w natywnym systemie plików Linuksa (np. w katalogu `~/`).

### Zadanie 4.

Celem zadania jest sprawdzenie, jak zachowuje się dołączone przez `svn:externals` zewnętrzne repozytorium.

1. Utworzenie folderu *externals*:

    ```bash
    svn mkdir externals
    svn commit -m "Utworzenie podkatalogu externals"
    ```

2. Ustawienie właściwości `svn:externals` (sprawi to, że zewnętrzne repozytorium będzie automatycznie pobierane do `externals/info`):

    ```bash
    svn propset svn:externals "info https://repo.cs.pwr.edu.pl/info/" externals
    svn commit -m "Ustawienie svn:externals na externals"
    ```

3. Działanie bez flagi `--ignore-externals` (w osobnej kopii roboczej):

    ```bash
    mkdir copy_with_externals && cd copy_with_externals
    svn checkout https://repo.cs.pwr.edu.pl/student_index
    cd student_index
    svn update
    ```

4. Działanie z flagą `--ignore-externals` (w osobnym katalogu roboczym):

    ```bash
    svn update --ignore-externals
    cd ../.. && mkdir copy_without_externals && cd copy_without_externals
    svn checkout https://repo.cs.pwr.edu.pl/student_index --ignore-externals
    cd student_index
    svn log -v externals
    ```

### Zadanie 5.

Celem zadania jest pokazanie, jak działają blokady plików w SVN na przykładzie dwóch kopii roboczych (`copy_1` i `copy_2`):

1. Tworzymy plik testowy w pierwszej kopii i aktualizujemy drugą:

    ```bash
    # w copy_1
    echo "Testowy plik do blokady" > plik.txt
    svn add plik.txt
    svn commit -m "Dodanie pliku do testowania blokad"

    # w copy_2
    svn update
    ```

2. Założenie blokady w pierwszej kopii i próba zablokowania w drugiej (bez `--force` zakończy się błędem):

    ```bash
    # w copy_1
    svn lock plik.txt -m "Blokada pliku do testów"
    svn info plik.txt

    # w copy_2
    svn lock plik.txt -m "Próba zwykłej blokady" # błąd: plik jest już zablokowany
    ```

3. Złamanie blokady przez drugą kopię roboczą (odblokowanie cudzej blokady):

    ```bash
    # w copy_2
    svn unlock --force plik.txt
    ```

4. Kradzież blokady — najpierw ponownie zakładamy blokadę w pierwszej kopii, a następnie przejmujemy ją w drugiej za pomocą `--force`:

    ```bash
    # w copy_1
    svn lock plik.txt -m "Ponowna blokada pliku"

    # w copy_2
    svn lock plik.txt --force -m "Podkradanie blokady"
    svn info plik.txt
    ```

5. Zdjęcie blokady i sprawdzenie logu:

    ```bash
    # w copy_2
    svn unlock plik.txt
    svn info plik.txt
    svn log -v plik.txt
    ```

### Zadanie 6.

Celem zadania jest pokazanie śledzenia historii plików po przeniesieniach i zmianach nazw oraz różnicy między *peg-revision* a *operative revision*.

1. W kolejnych 5 osobnych commitach tworzymy pliki, przenosimy je i zmieniamy ich nazwy:

    ```bash
    svn mkdir a b
    echo "Zawartość pliku a.txt" > a/a.txt
    echo "Zawartość pliku b.txt" > b/b.txt
    svn add a/a.txt b/b.txt
    svn commit -m "Dodanie katalogów a i b z plikami a.txt i b.txt" # np. r1

    svn move b/b.txt a/b.txt
    svn move a/a.txt b/a.txt
    echo "Nowy wiersz w pliku b.txt" >> a/b.txt
    echo "Nowy wiersz w pliku a.txt" >> b/a.txt
    svn commit -m "Przeniesienie b.txt do a oraz a.txt do b i dodanie nowego wiersza tekstu" # np. r2

    echo "Dodatkowy wiersz w pliku a.txt przed zmianą nazwy" >> b/a.txt
    svn move b/a.txt b/c.txt
    svn commit -m "Zmiana nazwy a.txt na c.txt i dodanie nowego wiersza tekstu" # np. r3

    echo "Dodatkowy wiersz w pliku b.txt przed zmianą nazwy" >> a/b.txt
    svn move a/b.txt a/a.txt
    svn commit -m "Zmiana nazwy b.txt na a.txt i dodanie nowego wiersza tekstu" # np. r4

    echo "Nowy plik b.txt w katalogu b" > b/b.txt
    svn add b/b.txt
    svn commit -m "Dodanie nowego pliku b.txt w katalogu b" # np. r5
    ```

2. Wyświetlanie historii oraz porównanie *peg-revision* i *operative revision* (na przykładzie wcześniejszej rewizji `r1` względem `HEAD`):

    ```bash
    # Przegląd historii wszystkich operacji w poszczególnych rewizjach
    svn log -v

    # Peg Revision (@HEAD): identyfikujemy plik po jego aktualnej ścieżce z HEAD (b/c.txt),
    # a -r <r1> cofa się w jego historii do r1 (gdzie nazywał się jeszcze a/a.txt)
    svn cat -r <r1> b/c.txt@HEAD

    # Peg Revision (@<r1>) vs śledzenie z HEAD:
    # W r1 pod ścieżką a/a.txt znajdował się plik a.txt, natomiast obecny a/a.txt@HEAD
    # cofnięty do r1 (-r <r1>) pokazuje zawartość dawnego b/b.txt (b/c.txt@<r1> nie istnieje)
    svn cat a/a.txt@<r1>
    svn cat -r <r1> a/a.txt@HEAD
    svn cat b/c.txt@<r1>

    # Porównanie zawartości między rewizjami z zachowaniem śledzenia historii przeniesień
    svn diff -r <r1>:<r5> a/a.txt
    ```

## Sprawozdania i dane testowe

Sprawozdania z wykonania zadań znajdują się bezpośrednio w tym katalogu w formacie `asciinema` (`*.cast`):
- [zadanie_1.cast](zadanie_1.cast)
- [zadanie_2.cast](zadanie_2.cast)
- [zadanie_3.cast](zadanie_3.cast)
- [zadanie_4.cast](zadanie_4.cast)
- [zadanie_5.cast](zadanie_5.cast)
- [zadanie_6.cast](zadanie_6.cast)

Można je odtworzyć w terminalu poleceniem:

```bash
asciinema play zadanie_1.cast
```

Wszystkie operacje były wykonywane na prywatnym repozytorium studenckim SVN (nie są wymagane żadne zewnętrzne pliki testowe poza adresem `https://repo.cs.pwr.edu.pl/info/` użytym w Zadaniu 4).
