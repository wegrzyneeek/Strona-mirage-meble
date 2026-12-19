# Mirage Meble – strona internetowa

Statyczna strona one-page stolarni mebli na wymiar. Czysty HTML + CSS + Vanilla JS (bez zewnętrznych bibliotek, poza fontami Google), gotowa do hostowania na GitHub Pages.

Sekcje: start z interaktywnym próbnikiem dekorów (rysunek kuchni zmienia kolor frontów i blatu), marki płyt i okuć, meble (kuchnie, szafy, garderoby, zabudowy RTV, łazienki, przedpokój i biuro), materiały (przekrój płyty, lakier, akryl, fornir, blaty, okucia), jak pracujemy, realizacje (galeria + podgląd), opinie i B2B, pytania, kontakt z formularzem.

## Publikacja na GitHub Pages
1. Repozytorium → **Settings → Pages**.
2. *Source*: **Deploy from a branch**, wybierz gałąź ze stroną, folder `/ (root)` → **Save**.
3. Po ok. minucie strona będzie dostępna pod adresem `https://<użytkownik>.github.io/<repozytorium>/`.

## Jak dodać zdjęcia realizacji
1. Wgraj zdjęcia (JPG, najlepiej ok. 1600 px szerokości) do folderu `img/realizacje/`.
2. W pliku `index.html` znajdź na dole listę `const realizacje = [ ... ]` i dopisz wiersz na każde zdjęcie:
   ```js
   { src: 'img/realizacje/kuchnia-1.jpg', title: 'Kuchnia z wyspą, fronty lakierowane', cat: 'Kuchnie' },
   ```
   Filtry (Kuchnie, Szafy i garderoby…) tworzą się same z pola `cat`.

## Jak podmienić rysunki w sekcji „Meble” na zdjęcia
W każdej karcie `.cat-pic` dopisz `<img src="img/realizacje/plik.jpg" alt="opis">` – zdjęcie przykryje rysunek.

## Formularz
Działa przez FormSubmit.co bez zakładania konta. Po pierwszym wysłanym zgłoszeniu na skrzynkę meble.mirage24@gmail.com przyjdzie e-mail „Action Required: Activate FormSubmit” – kliknij przycisk aktywacji jeden raz. Wybrany w próbniku dekor dochodzi w zgłoszeniu jako pole „wybrany_dekor”.

## Materiały marki (folder `img/`)
| Plik | Zastosowanie |
|---|---|
| `logo-poziome-ciemne.png` | poziome logo w nawigacji (jasne tło) |
| `logo-mirage-jasne.png` | pełne logo na ciemne tła (stopka) |
| `logo-mirage-ciemne.png` | pełne logo na jasne tła |
| `logo-znak-jasny.png`, `logo-napis-jasny.png` | części loga na ciemne tła |
| `logo-mirage-zielone.jpg`, `mirage-plakat.jpg` | oryginały (social media, podgląd linku) |
| `kuchnia-mirage.jpg` | pierwsze zdjęcie w realizacjach |
| `favicon.png` | ikona karty przeglądarki |

## Paleta
| Rola | HEX |
|---|---|
| Ciepła biel – tło | `#FAF8F5` |
| Grafit z logo – tekst, ciemne sekcje | `#1D1D1B` / `#232321` |
| Dąb z logo – akcent | `#B07A45` |
| Ściana / piasek | `#F1EDE6` |

Fonty: **Jost** (nagłówki, geometryczny jak napis w logo) + **DM Sans** (tekst).
