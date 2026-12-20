// =====================================================
//  Przelotka kablowa do blatu – model parametryczny
//  Dwie części: TULEJA (wkładana w otwór) + POKRYWKA (z wycięciem na kable)
//  Wymiary w milimetrach. Zmień parametry poniżej i wyeksportuj STL (F6, potem F7).
// =====================================================

/* [Główne wymiary] */
otwor        = 60;    // średnica otworu w blacie (np. 60 lub 80)
luz_otworu   = 0.3;   // ile tuleja ma być mniejsza od otworu (wcisk / luz)
glebokosc    = 20;    // długość tulei pod kołnierzem (nie musi = grubość blatu)
scianka      = 2.0;   // grubość ścianki tulei

/* [Kołnierz] */
szer_kolnierza = 6;   // o ile kołnierz wystaje poza otwór (na stronę)
gr_kolnierza   = 3.0; // grubość kołnierza (część na blacie)
gniazdo_gl     = 1.8; // głębokość gniazda na pokrywkę w kołnierzu
gniazdo_szer   = 1.5; // szerokość półki, na której leży pokrywka

/* [Pokrywka] */
luz_pokrywki = 0.25;  // luz między pokrywką a gniazdem (na stronę)
wpust_dl     = 6;     // długość pierścienia wchodzącego w tuleję
wpust_scianka= 1.6;
szer_wyciecia= 0;     // szerokość wycięcia na kable; 0 = automatycznie (~1/3 średnicy)

/* [Druk] */
czesc = "obie";       // "tuleja", "pokrywka" lub "obie"
$fn = 128;

// ---------- obliczenia ----------
D_zew   = otwor - luz_otworu;          // zewn. średnica tulei
D_wew   = D_zew - 2*scianka;           // wewn. średnica tulei (przelot)
D_kol   = otwor + 2*szer_kolnierza;    // średnica kołnierza
D_gn    = D_wew + 2*gniazdo_szer;      // średnica gniazda na pokrywkę
D_pok   = D_gn - 2*luz_pokrywki;       // średnica dysku pokrywki
D_wp    = D_wew - 2*luz_pokrywki;      // zewn. średnica wpustu pokrywki
W_slot  = szer_wyciecia > 0 ? szer_wyciecia : round(D_wew/3);
faz     = 1.2;                         // fazka górnej krawędzi kołnierza

module tuleja() {
    difference() {
        union() {
            // tuleja
            cylinder(d = D_zew, h = gr_kolnierza + glebokosc);
            // kołnierz z fazką (drukowany na stole = góra przelotki)
            cylinder(d1 = D_kol - 2*faz, d2 = D_kol, h = faz);
            translate([0,0,faz]) cylinder(d = D_kol, h = gr_kolnierza - faz);
        }
        // przelot
        translate([0,0,-1]) cylinder(d = D_wew, h = gr_kolnierza + glebokosc + 2);
        // gniazdo na pokrywkę
        translate([0,0,-1]) cylinder(d = D_gn, h = gniazdo_gl + 1);
        // lekka fazka na dole tulei – łatwiej wcisnąć w otwór
        translate([0,0,gr_kolnierza + glebokosc - 1])
            difference() {
                cylinder(d = D_zew + 2, h = 2);
                cylinder(d1 = D_zew, d2 = D_zew - 2, h = 1);
            }
    }
}

module pokrywka() {
    difference() {
        union() {
            // dysk (drukowany wierzchem do stołu)
            cylinder(d = D_pok, h = gniazdo_gl);
            // pierścień wchodzący w tuleję
            cylinder(d = D_wp, h = gniazdo_gl + wpust_dl);
        }
        // wnętrze pierścienia
        translate([0,0,gniazdo_gl]) cylinder(d = D_wp - 2*wpust_scianka, h = wpust_dl + 1);
        // wycięcie na kable: od krawędzi do ~środka, z zaokrąglonym końcem
        translate([0,0,-1]) hull() {
            translate([0, 0, 0]) cylinder(d = W_slot, h = gniazdo_gl + wpust_dl + 2);
            translate([D_pok, 0, 0]) cylinder(d = W_slot, h = gniazdo_gl + wpust_dl + 2);
        }
    }
}

if (czesc == "tuleja") tuleja();
else if (czesc == "pokrywka") pokrywka();
else {
    tuleja();
    translate([D_kol/2 + D_pok/2 + 6, 0, 0]) pokrywka();
}
