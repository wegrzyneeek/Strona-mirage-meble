# Przelotki kablowe do blatu (druk 3D)

Dwuczęściowa przelotka: **tuleja** wciskana w otwór w blacie oraz **pokrywka** z wycięciem na kable.

| Plik | Otwór w blacie | Kołnierz | Przelot (wewn.) | Wycięcie na kable |
|---|---|---|---|---|
| `przelotka_60mm_tuleja.stl` + `przelotka_60mm_pokrywka.stl` | Ø60 mm | Ø72 mm | Ø55,7 mm | 19 mm |
| `przelotka_80mm_tuleja.stl` + `przelotka_80mm_pokrywka.stl` | Ø80 mm | Ø92 mm | Ø75,7 mm | 25 mm |

Tuleja ma 20 mm długości pod kołnierzem, więc pasuje do blatów 18–38 mm.

## Druk
- Obie części są już ułożone do druku: **kołnierz tulei i wierzch pokrywki leżą na stole**, więc strona widoczna na blacie wychodzi gładka. Podpory nie są potrzebne.
- Materiał: PLA albo PETG (PETG jest odporniejszy na ciepło i uderzenia).
- Warstwa 0,2 mm, 3 obrysy, wypełnienie 15–20%.

## Zmiana wymiarów
Otwórz `przelotka.scad` w programie [OpenSCAD](https://openscad.org) i zmień parametry na górze pliku, np. `otwor = 70;`. Potem naciśnij F6 i wyeksportuj STL (F7).
- Tuleja wchodzi za luźno w otwór: zmniejsz `luz_otworu` (np. 0.1).
- Tuleja wchodzi za ciasno: zwiększ `luz_otworu` (np. 0.5).
- Pokrywka wypada albo nie wchodzi: zmień `luz_pokrywki`.
