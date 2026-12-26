## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 3.

## Wprowadzenie

### **tmux**

Od tej listy sposób tworzenia sprawozdań zmienia się z *asciinema* na statyczne logi tekstowe (np. z *tmux* lub *stterm*). Krótki przewodnik po programie `tmux`:

1. Instalacja:

    ```bash
    sudo apt-get install tmux
    ```

2. Podstawowe skróty:

    | Skrót klawiszowy       | Opis                                                                 |
    |-------------------------|----------------------------------------------------------------------|
    | `Ctrl-b`               | Domyślny prefix używany do aktywowania poleceń tmux.                |
    | `Ctrl-b c`             | Utwórz nowe okno w bieżącej sesji.                                  |
    | `Ctrl-b n`             | Przełącz na następne okno.                                          |
    | `Ctrl-b p`             | Przełącz na poprzednie okno.                                        |
    | `Ctrl-b &`             | Zamknij bieżące okno.                                               |
    | `Ctrl-b ,`             | Zmień nazwę bieżącego okna.                                         |
    | `Ctrl-b d`             | Odłącz sesję tmux, pozostawiając ją działającą w tle.              |
    | `Ctrl-b w`             | Wyświetl listę wszystkich okien.                                    |
    | `Ctrl-b %`             | Podziel bieżący panel pionowo (tworzy nowy panel po prawej).        |
    | `Ctrl-b "`             | Podziel bieżący panel poziomo (tworzy nowy panel poniżej).          |
    | `Ctrl-b z`             | Maksymalizuj bieżący panel (powiększ/zmniejsz).                    |
    | `Ctrl-b x`             | Zamknij bieżący panel.                                              |
    | `Ctrl-b o`             | Przełącz na kolejny panel w bieżącym oknie.                        |
    | `Ctrl-b {`             | Przesuń bieżący panel w lewo.                                       |
    | `Ctrl-b }`             | Przesuń bieżący panel w prawo.                                      |
    | `Ctrl-b t`             | Wyświetl zegar w panelu.                                            |
    | `Ctrl-b ?`             | Wyświetl pomoc ze wszystkimi skrótami klawiszowymi.                |
    | `Ctrl-b [`             | Przejdź w tryb kopiowania (scrollback).                             |
    | `Ctrl-b ]`             | Wklej tekst z bufora.                                               |
    | `Ctrl-b :`             | Otwórz wiersz poleceń tmux, aby wpisać komendę.                    |

3. Sprawozdanie:

    Przed zakończeniem sesji *tmux* należy wykonać następujące polecenie, które zapisze log z obecnego panelu (uwaga, aby nie nadpisać poprzedniego pliku!):

    ```bash
    tmux capture-pane -p -S'-' -E'-' >> my-log
    ```

    Dla plików tekstowych i sprawozdań w SVN warto ustawić kodowanie UTF-8:

    ```bash
    svn propset svn:mime-type 'text/plain;charset=utf-8' my-log
    ```

## Zadania

### Zadanie 1.

Praca zespołowa w grupowym repozytorium SVN nad aplikacją `app_1` (utworzenie własnej gałęzi w `^/app1/branches`, implementacja modułu, synchronizacje z `trunk`, reintegracja gałęzi z `trunk`, usunięcie zbędnej gałęzi oraz utworzenie tagu).

Wymagane kroki weryfikacyjne w sprawozdaniu tekstowym:
- polecenia `svn` wykonywane podczas pracy (oraz `cat` w przypadku rozwiązywania konfliktów),
- `svn mergeinfo` pokazujące rewizje scalone z `trunk` do gałęzi,
- kompilacja i uruchomienie projektu z `trunk` (po reintegracji) oraz z utworzonego tagu,
- `svn diff` między rewizją w `trunk` a tagiem (brak różnic),
- `svn log` plików w tagu i w ostatniej rewizji gałęzi,
- `svn log -g` oraz `svn blame` pokazujące własne zmiany w projekcie.

### Zadanie 2.

Skrypt [zadanie_L3_Z2.sh](zadanie_L3_Z2.sh) zlicza sumaryczną liczbę wystąpień słów we wszystkich plikach w podanym poddrzewie repozytorium SVN dla wskazanej rewizji operacyjnej (wykorzystuje [zadanie_L1_Z2.sh](../lista_1/zadanie_L1_Z2.sh)).

```bash
./zadanie_L3_Z2.sh 15 https://repo.cs.pwr.edu.pl/info/SP/l3/a/
./zadanie_L3_Z2.sh 23 https://repo.cs.pwr.edu.pl/info/SP/l3/a/
```

### Zadanie 3.

Skrypt [zadanie_L3_Z3.sh](zadanie_L3_Z3.sh) dla każdego słowa drukuje liczbę plików, w których ono występuje, w podanym poddrzewie repozytorium SVN dla wskazanej rewizji operacyjnej (wykorzystuje [zadanie_L1_Z3.sh](../lista_1/zadanie_L1_Z3.sh)).

```bash
./zadanie_L3_Z3.sh 15 https://repo.cs.pwr.edu.pl/info/SP/l3/a/
./zadanie_L3_Z3.sh 18 https://repo.cs.pwr.edu.pl/info/SP/l3/a/
```
