## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 1.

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

Celem zadanie jest pokazanie przydzielania i odbierania uprawnień do wykonywania przykładowemu skrytowi *skrypt.sh*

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

### Zadanie 5.

### Zadanie 6.

## Folder testowy