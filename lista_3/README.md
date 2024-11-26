## PWR_SEMESTR_7_SRODOWISKO_PROGRAMISTY

# Lista 2.

## Wprowadzenie

### **tmux**

Od tej listy zmieniamy sposób tworzenia sprawozdań z *asciinema* na *tmux*. Krótki (i bardzo uproszczony) przewodnik po tym programie:

1. Instalacja:

    ```
    sudo apt-get install tmux
    ```

2. Podstawowe skróty:

    | Skrót klawiszowy       | Opis                                                                 |
    |-------------------------|----------------------------------------------------------------------|
    | `Ctrl-b`               | Domyślny prefix używany do aktywowania poleceń tmux.                |
    | `Ctrl-b c`             | Utwórz nową sesję (nowe okno).                                      |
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

    Przed zakończeniem sesji *tmux* należy wykonać następujące polecenie, które zapisze log z obecnej sesji (uwaga, aby nie nadpisać pliku!):

    ```
    tmux capture-pane -p -S'-' -E'-' >> my-log
    ```

## Zadania

### Zadanie 1.

### Zadanie 2.

### Zadanie 3.
