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