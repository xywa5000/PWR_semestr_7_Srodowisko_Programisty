## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 1.

## Zadania

Wszytskie skrypty napisane są w bashu. Dla każdego należy przy uruchamianiu podać folder jako argument.

### Zadanie 1.

Drukowanie wszystkich plików regularnych w podanym folderze i podfolderach.

### Zadanie 2.

Zlicza sumaryczną liczbę wystąpień słów we wszytskich plikach.

### Zadanie 3.

Dla każdego słowa drukuje liczbę plików w którym ono występuje.

### Zadanie 4.

Dla każdego słowa wyświetla ścieżkę do pliku i linię w któryej występuje

### Zadanie 5.

Zmienia wybrany znak na inny we wszystkich słowach we wszystkich plikach.

### Zadanie 6.

Drukuje słowa występujące więcej niż raz w jednej linii razem z linią oraz ścieżką do pliku.

## Folder testowy

W repozytorium jest folder testowy **example_dir**  na którym można uruchomić wszystkie skrypy, aby je przetestować.

```
example_dir
|
+---doc_1.txt
+---doc_2.txt
|
+---dir_1
|   |
|   +---doc_3.txt
|   +---doc_4.txt
|
+---dir_2
|   |
|   +---doc_5.txt
|   +---doc_6.txt
|   +---doc_7.txt
|
+---dir_3
    |
    +---doc_8.txt
    |
    +---dir_4
        |
        +---doc_9.txt
```

W plikach znajduje się 12 słów: *a, b, c, aa, bb, cc, ab, ac, ba, bc, ca, cb*.

doc_1.txt:

```
a b c
```

doc_2.txt:

```
a ab ac
a bc ba
```

doc_3.txt:

```
b b
ca
cb
b
```

doc_4.txt:

```
aa bb cc
a b c
```

doc_5.txt:

```
c c ca
```

doc_6.txt:

```
b a
ba bc
ab ac
ca cb
```

doc_7.txt:

```
aa b
bb c 
cc a 
```

doc_8.txt:

```
bc ca ab
```

doc_9.txt:

```
a a b b c bc
ac ab

cc
bb
```

## Uruchamianie

Jeśli pliki w repozytorium nie są w fomacie linuxowym należy je przekonwertować:

```
# instalacja narzedzia
$ sudo apt install dos2unix
# uzycie na wskazanym pliku
$ dos2unix <nazwa pliku>
```

Następnie należy nadać uprawnienia do wykonywania:

```
$ chmod +x <nazwa pliku>
```

Uruchomienie skryptu:

```
$ <sciezka do pliku> <argumenty>
```