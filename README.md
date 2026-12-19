# Mirage Meble – strona internetowa

Statyczna strona one-page stolarni mebli na wymiar. Czysty HTML + CSS + Vanilla JS (bez zewnętrznych bibliotek, poza fontami Google), gotowa do hostowania na GitHub Pages.

Strona pełnoekranowa: każda sekcja zajmuje cały ekran, a kolejną odsłania się kółkiem myszy, strzałką w dół (↓ / PageDown / spacja), przesunięciem palca na telefonie albo kropkami po prawej. Zdjęcie nowej sekcji wjeżdża z dołu jak kurtyna, a tekst pojawia się warstwami.

Sekcje: start, o nas, kuchnie, szafy i garderoby, zabudowy RTV, łazienki, materiały i okucia, jak pracujemy, realizacje, opinie i B2B, kontakt z formularzem. Każda ma własny adres, np. `#kuchnie`.

## Publikacja na GitHub Pages
1. Repozytorium → **Settings → Pages**.
2. *Source*: **Deploy from a branch**, wybierz gałąź ze stroną, folder `/ (root)` → **Save**.
3. Po ok. minucie strona będzie dostępna pod adresem `https://<użytkownik>.github.io/<repozytorium>/`.

## Jak dodać zdjęcia realizacji
1. Wgraj zdjęcia (JPG, najlepiej ok. 1600 px szerokości) do folderu `img/realizacje/`.
2. W pliku `index.html` znajdź na dole listę `const realizacje = [ ... ]` i dopisz wiersz na każde zdjęcie:
   ```js
   { src: 'img/realizacje/kuchnia-1.jpg', title: 'Kuchnia z wyspą, fronty lakierowane' },
   ```
   Filtry (Kuchnie, Szafy i garderoby…) tworzą się same z pola `cat`.

## Zdjęcia w tle sekcji (folder `img/zdjecia/`)
Obecne zdjęcia tła to **tymczasowe zdjęcia poglądowe z Unsplash** (licencja Unsplash, do użytku komercyjnego). Najlepiej zastąpić je własnymi realizacjami:
wgraj swoje zdjęcie pod **tą samą nazwą** (poziome, min. 2000 px szerokości), a strona sama je podmieni.

| plik | sekcja |
|---|---|
| `kuchnia-wyspa.jpg` | start |
| `kuchnia-ciemna.jpg` | kuchnie |
| `garderoba.jpg` | szafy i garderoby (zdjęcie pionowe) |
| `salon-rtv.jpg` | zabudowy RTV |
| `lazienka.jpg` | łazienki |
| `fronty-zielone.jpg` | materiały |
| `kuchnia-polysk.jpg` | jak pracujemy |
| `kuchnia-grafit.jpg` | realizacje (tło) |
| `lazienka-lamele.jpg` | opinie |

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
