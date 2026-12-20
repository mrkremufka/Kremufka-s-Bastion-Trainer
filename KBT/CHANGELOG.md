# KBT v0.9 — zmiany od v0.82

## Backup Gold Practice

- Dodano trening backupów złota dla wszystkich czterech typów bastionów: Bridge, Housing, Treasure i Stables.
- Przygotowano łącznie 10 backupów: 4 Bridge, 3 Housing, 2 Treasure i 1 Stables.
- Dodano menu na czacie z wyborem pojedynczego backupu oraz opcją **All**, uruchamiającą backupy wybranego bastionu w losowej kolejności, bez powtórek.
- Trening korzysta z bastionu i trybu wybranego w Misc Practice.
- **Learning** pokazuje oznaczenia trasy; **Practice** ukrywa oznaczenia i wskaźnik celu. Wyniki obu trybów są rozdzielone.
- Backupy mają osobny katalog danych, nie pojawiają się w Custom Routes i nie zajmują ich ID. Zabezpieczono zapisane układy przed nadpisaniem przy ponownym użyciu zwolnionych ID.

## Savestates

- Tworzenie savestate’u zapisuje teraz stan tymczasowy. Opcje **Save** i **Discard** na czacie pozwalają zdecydować, czy dodać go do Save Start.
- Kolejne utworzenie savestate’u zastępuje poprzedni stan tymczasowy.
- Dodano ustawienie **Savestate Tool Behavior: Normal / Reversed**, pozwalające zamienić działanie Drop i Shift + Drop.
- Komunikaty o tworzeniu i przywracaniu savestate’ów uwzględniają wybrany sposób sterowania.
- Przy uruchamianiu zapisanego savestate’u z Save Start zerowany jest czas treningu.
- Usprawniono obsługę zapisu, odrzucania i właściciela tymczasowego savestate’u.

## Poprawki

- Dodano wykrywanie i automatyczną odbudowę zduplikowanego selektora bastionów w Misc Practice oraz dodatkową obsługę kliknięć.
- Naprawiono pozostawanie przedmiotu Center Wall u gracza po zmianie ustawienia. Sprawdzono kompletność listy czyszczonych ikon menu.
- Zmieniono zliczanie piglinów w panelu informacji, ograniczając grupowanie do pobliskiej wysokości zamiast całej pionowej kolumny bastionu.
- Zmieniono dźwięk wiadomości tras w Route Practice.
- Oddzielono losowanie seedów lootu skrzyń od bieżącego stanu generatora bastionu.

## W trakcie prac

- Przygotowano kolejkę zbiorczego importu tras NBT i poprawki obsługi pełnych snapshotów. Automatyczne uruchamianie kolejki jest wyłączone; funkcje pozostają w datapacku do dalszego dopracowania.

---

Zakres opracowano na podstawie porównania z tagiem `kbt082` oraz bieżących zmian projektu. Import 23 plików NBT nie jest tu oznaczony jako ukończony. Kopie świata mogą mieć różną zawartość zapisanych tras i backupów; przed publikacją v0.9 należy sprawdzić zawartość konkretnej mapy wydania.
