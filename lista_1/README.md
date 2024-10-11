## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 1.

## Zadania

### Zadanie 1.

### Zadanie 2.

### Zadanie 3.

### Zadanie 4.

### Zadanie 5.

### Zadanie 6.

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