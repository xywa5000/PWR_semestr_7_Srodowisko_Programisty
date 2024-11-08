## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 2.

## Zadania

### Zadanie 1.

Celem zadania jest stworzenie konfliku za pomocą dwóch kopii roboczych, a następnie rozwiązanie go ręcznie.

1. Tworzymy dwie kopie robocze tego samego repozytorium:

    ```
    ./copy_1$ snv checkout https://repo.cs.pwr.edu.pl/student_index
    ./copy_2$ snv checkout https://repo.cs.pwr.edu.pl/student_index
    ```

2. W pierwszej kopii tworzymy plik *plik.txt* i zatwierdzamy zmiany:

    ```
    ./copy_1$ echo "Linia początkowa" > plik.txt
    ./copy_1$ svn add plik.txt
    ./copy_1$ svn commit -m "Dodanie pliku tekstowego" 
    ```

3. Synchronizujemy drugą kopię i wprowadzamy zmiany w *plik.txt*:

    ```
    ./copy_2$ svn update
    ./copy_2$ echo "Zmiana w kopii 2" >> plik.txt
    ./copy_2$ svn commit -m "Zmiana w kopii 2"
    ```

4. Zmieniamy (bez synchronizowania!) *plik.txt* w pierwszej kopii:

    ```
    ./copy_1$ echo "Zmiana w kopii 1" >> plik.txt
    ./copy_1$ svn update # w tym momencie svn wykryje konflikt
    ```

5. Rozwiązanie konfliktu:

    SVN automatycznie utworzy trzy pliki:

    - plik.txt.rOLDREV,
    - plik.txt.rNEWREV,
    - plik.txt.mine,

    aby ręcznie rozwiązać konflikt edytujemy w ramach potrzeb *plik.txt* usuwając znaczniki konfliktu, po usunięciu niechcianej wersji zatwierdzamy:

    ```
    ./copy_1$ svn resolve --accept=working plik.txt
    ./copy_1$ svn commit -m "Ręczne rozwiązanie konfliktu"
    ```

### Zadanie 2.

Celem zadania jest zademonstrowanie działania polecenia *sparse directories* z różnymi parametrami. Potrzebne będzie drzewo folderów, najlepiej z wieloma poziomammi i plikami na różnych poziomach - można wykorzystać strukturę z pierwszej listy.

1. Pobieranie pustego folderu:

    ```
    svn update --set-depth empty .
    ```

2. Pobieranie tylko jednego folderu z *projekt*:

    ```
    svn update --set-depth immediates projekt/folder_1
    ```

3. Pobieranie wszytskich plików i podfolderów wewnątrz *folder_2*:

    ```
    svn update --set-depth infinity projekt/folder_2
    ```

4. Pobieranie *folder_3* i plików w nim, ale nie podfolderów:

    ```
    svn update --set-depth files projekt/folder_3
    ```

5. Można zmieniać głębokość pobranych wczesniej katalogów, przykładowo modyfikacja punktu drugiego:

    ```
    svn update --set-depth infinity projekt/folder_1
    ```

### Zadanie 3.

Celem zadanie jest pokazanie przydzielania i odbierania uprawnień do wykonywania przykładowemu skrytowi *skrypt.sh*.

1. Tworzenie przykładowego skryptu:

    ```
    echo '#!/bin/bash' > skrypt.sh
    echo 'echo "To jest test skryptu."' >> skrypt.sh
    svn add skrypt.sh
    svn commit -m "Dodanie skryptu"
    ```

2. Ustawienie własności **svn:executable** i sprawdzenie uprawnień:

    ```
    svn propset svn:executable on skrypt.sh
    svn commit -m "Ustawienie svn:executable na skrypcie"
    svn proplist skrypt.sh
    ```

3. Usunięcie własności **svn:executable** i sprawdzenie uprawnień:

    ```
    svn propdel svn:executable skrypt.sh
    svn commit -m "Usunięcie svn:executable ze skryptu"
    svn proplist skrypt.sh
    ```

### Zadanie 4.

Celem zadania jest sprawdzenie jak zachowuje się dodane zewnętrzne repozytorium.

1. Utworzenie folderu *externals*:

    ```
    svn mkdir externals
    svn commit -m "Utworzenie podkatalogu externals"
    ```

2. Ustawienie właściwości:

    ```
    svn propset svn:externals "info https://repo.cs.pwr.edu.pl/info/" externals
    svn commit -m "Ustawienie svn:externals na externals"
    ```

3. Import zewnętrznego repozytorium:

    ```
    svn checkout https://repo.cs.pwr.edu.pl/info/
    ```

4. Jak działa bez flagi:

    ```
    svn update
    svn checkout https://repo.cs.pwr.edu.pl/student_index
    ```

5. Jak działa z flagą:

    ```
    svn update --ignore-externals
    svn checkout https://repo.cs.pwr.edu.pl/student_index --ignore-externals
    ```

### Zadanie 5.

Celem zadania jest pokazanie jak działają blokady plików w svn:

1. Tworzymy plik testowy:

    ```
    echo "Testowy plik do blokady" > plik.txt
    svn add plik.txt
    svn commit -m "Dodanie pliku do testowania blokad"
    ```

2. Założenie blokady:

    ```
    svn lock plik.txt -m "Blokada pliku do testów"
    ```

3. Złamanie blokady przez innego użytkownika:

    ```
    svn unlock --force plik.txt
    ```

4. Kradzież blokady - nałożenie nowej, nawet jeśli już byłą nałożona przez innego użytkownika:

    ```
    svn lock plik.txt --force -m "Podkradanie blokady"
    ```

5. Usuwanie blokady:

    ```
    svn unlock plik.txt
    ```

### Zadanie 6.

Celem zadania jest pokazanie jak działa przeglądanie historii repozytorium.

1. Tworzymy pliki, zmieniamy ich nazwy i lokalizacje:

    ```
    svn mkdir a b
    echo "Zawartość pliku a.txt" > a/a.txt
    echo "Zawartość pliku b.txt" > b/b.txt
    svn add a b
    svn commit -m "Dodanie katalogów a i b z plikami a.txt i b.txt"

    svn move b/b.txt a/b.txt
    svn move a/a.txt b/a.txt
    echo "Nowy wiersz w pliku b.txt" >> a/b.txt
    echo "Nowy wiersz w pliku a.txt" >> b/a.txt
    svn commit -m "Przeniesienie b.txt do a oraz a.txt do b i dodanie nowego wiersza tekstu"

    echo "Dodatkowy wiersz w pliku a.txt przed zmianą nazwy" >> b/a.txt
    svn move b/a.txt b/c.txt
    svn commit -m "Zmiana nazwy a.txt na c.txt i dodanie nowego wiersza tekstu"

    echo "Dodatkowy wiersz w pliku b.txt przed zmianą nazwy" >> a/b.txt
    svn move a/b.txt a/a.txt
    svn commit -m "Zmiana nazwy b.txt na a.txt i dodanie nowego wiersza tekstu"

    echo "Nowy plik b.txt w katalogu b" > b/b.txt
    svn add b/b.txt
    svn commit -m "Dodanie nowego pliku b.txt w katalogu b"
    ```

2. Wyświetlanie historii repozytorium:

    ```
    # svn log do przeglądania historii wszystkich operacji, które wykonaliśmy w poszczególnych rewizjach
    svn log -v

    # Peg Revision wskazuje na konkretny punkt w historii pliku bez względu na jego przenosiny czy zmiany nazw
    svn cat -r [numer_rewizji] b/c.txt@HEAD

    # Operative Revision odwołuje się do wersji operacyjnej dla pliku, ale odnosi się do bieżącej ścieżki i nazw, jakie plik ma w wybranej rewizji
    svn cat -r [numer_rewizji] b/c.txt

    # svn diff do porównania rewizji, aby zobaczyć, jak zawartość plików zmieniała się w trakcie kolejnych commitów
    svn diff -r [rewizja_początkowa]:[rewizja_końcowa] a/a.txt
    ```

## Folder testowy

Wszystkie dane testowe znajdują się w repozytorium studenckim SVN. W folderze **sp_lista_2** znajduje się podfolder **reports**, który zawiera rozwiązania w formacie ***.casst**. Wszytskie inne pliki, to pliki testowe.

Nalezy zaznaczyć, że do listy drugiej nie są wymagane żadne zewnętrze pliki testowe, więc instrukcje w opisach zadań są wystarczające do zrozumienia sensu rozwiązań.
