## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 1.

## Zadania

Wszytskie skrypty napisane są w bashu. Dla każdego należy przy uruchamianiu podać folder jako argument. Pod opisami są rezultaty działania skryptów na folderze testowym zawartym w repozytorium.

### Zadanie 1.

Drukowanie wszystkich plików regularnych w podanym folderze i podfolderach.

```
$ ./zadanie_L1_Z1.sh ./example_dir/
./example_dir/dir_1/doc_3.txt
./example_dir/dir_1/doc_4.txt
./example_dir/dir_2/doc_5.txt
./example_dir/dir_2/doc_6.txt
./example_dir/dir_2/doc_7.txt
./example_dir/dir_3/dir_4/doc_9.txt
./example_dir/dir_3/doc_8.txt
./example_dir/doc_1.txt
./example_dir/doc_2.txt
```

### Zadanie 2.

Zlicza sumaryczną liczbę wystąpień słów we wszytskich plikach.

```
$ ./zadanie_L1_Z2.sh ./example_dir/
      9 b
      8 a
      6 c
      4 ca
      4 bc
      4 ab
      3 cc
      3 bb
      3 ac
      2 cb
      2 ba
      2 aa
```

### Zadanie 3.

Dla każdego słowa drukuje liczbę plików w którym ono występuje.

```
$ ./zadanie_L1_Z3.sh ./example_dir/
a: 6 plików
aa: 2 plików
ab: 4 plików
ac: 3 plików
b: 6 plików
ba: 2 plików
bb: 3 plików
bc: 4 plików
c: 5 plików
ca: 4 plików
cb: 2 plików
cc: 3 plików
```

### Zadanie 4.

Dla każdego słowa wyświetla ścieżkę do pliku i linię w któryej występuje.

```
$ ./zadanie_L1_Z4.sh ./example_dir/
a: ./example_dir/dir_1/doc_4.txt:2:a b c
a: ./example_dir/dir_2/doc_6.txt:1:b a
a: ./example_dir/dir_2/doc_7.txt:3:cc a
a: ./example_dir/dir_3/dir_4/doc_9.txt:1:a a b b c bc
a: ./example_dir/doc_1.txt:1:a b c
a: ./example_dir/doc_2.txt:1:a ab ac
a: ./example_dir/doc_2.txt:2:a bc ba
aa: ./example_dir/dir_1/doc_4.txt:1:aa bb cc
aa: ./example_dir/dir_2/doc_7.txt:1:aa b
ab: ./example_dir/dir_2/doc_6.txt:3:ab ac
ab: ./example_dir/dir_3/dir_4/doc_9.txt:2:ac ab
ab: ./example_dir/dir_3/doc_8.txt:1:bc ca ab
ab: ./example_dir/doc_2.txt:1:a ab ac
ac: ./example_dir/dir_2/doc_6.txt:3:ab ac
ac: ./example_dir/dir_3/dir_4/doc_9.txt:2:ac ab
ac: ./example_dir/doc_2.txt:1:a ab ac
b: ./example_dir/dir_1/doc_3.txt:1:b b
b: ./example_dir/dir_1/doc_3.txt:4:b
b: ./example_dir/dir_1/doc_4.txt:2:a b c
b: ./example_dir/dir_2/doc_6.txt:1:b a
b: ./example_dir/dir_2/doc_7.txt:1:aa b
b: ./example_dir/dir_3/dir_4/doc_9.txt:1:a a b b c bc
b: ./example_dir/doc_1.txt:1:a b c
ba: ./example_dir/dir_2/doc_6.txt:2:ba bc
ba: ./example_dir/doc_2.txt:2:a bc ba
bb: ./example_dir/dir_1/doc_4.txt:1:aa bb cc
bb: ./example_dir/dir_2/doc_7.txt:2:bb c
bb: ./example_dir/dir_3/dir_4/doc_9.txt:5:bb
bc: ./example_dir/dir_2/doc_6.txt:2:ba bc
bc: ./example_dir/dir_3/dir_4/doc_9.txt:1:a a b b c bc
bc: ./example_dir/dir_3/doc_8.txt:1:bc ca ab
bc: ./example_dir/doc_2.txt:2:a bc ba
c: ./example_dir/dir_1/doc_4.txt:2:a b c
c: ./example_dir/dir_2/doc_5.txt:1:c c ca
c: ./example_dir/dir_2/doc_7.txt:2:bb c
c: ./example_dir/dir_3/dir_4/doc_9.txt:1:a a b b c bc
c: ./example_dir/doc_1.txt:1:a b c
ca: ./example_dir/dir_1/doc_3.txt:2:ca
ca: ./example_dir/dir_2/doc_5.txt:1:c c ca
ca: ./example_dir/dir_2/doc_6.txt:4:ca cb
ca: ./example_dir/dir_3/doc_8.txt:1:bc ca ab
cb: ./example_dir/dir_1/doc_3.txt:3:cb
cb: ./example_dir/dir_2/doc_6.txt:4:ca cb
cc: ./example_dir/dir_1/doc_4.txt:1:aa bb cc
cc: ./example_dir/dir_2/doc_7.txt:3:cc a
cc: ./example_dir/dir_3/dir_4/doc_9.txt:4:cc
```

### Zadanie 5.

Zmienia wybrany znak na inny we wszystkich słowach we wszystkich plikach.

```
# Domyślnie zmiana z 'a' na 'A'
$ ./zadanie_L1_Z5.sh ./example_dir/
# Sam skrypt nic nie wyświetla. Rezultat możemy sprawdzić za pomocą zadanie_2.sh
$ ./zadanie_L1_Z2.sh ./example_dir/
      9 b
      8 A
      6 c
      4 cA
      4 bc
      4 Ab
      3 cc
      3 bb
      3 Ac
      2 cb
      2 bA
      2 AA
```

### Zadanie 6.

Drukuje słowa występujące więcej niż raz w jednej linii razem z linią oraz ścieżką do pliku.

```
$ ./zadanie_L1_Z6.sh ./example_dir/
./example_dir/dir_1/doc_3.txt b: b b
./example_dir/dir_2/doc_5.txt c: c c ca
./example_dir/dir_3/dir_4/doc_9.txt b a: a a b b c bc
```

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