:- encoding(utf8).
:- use_module(library(lists), [list_to_set/2, member/2]).

% OPERATOR UCINANIA (!)

% ZADANIE nr 1. klasyfikuj(+Liczba, -Etykieta)
% ?- klasyfikuj(-7, E).   % E = ujemna (jedna odpowiedź)
% ?- klasyfikuj(0, E).    % E = zero (jedna odpowiedź)
% ?- klasyfikuj(2.5, E).  % E = dodatnia (jedna odpowiedź)

klasyfikuj(Liczba, Etykieta) :-
    Liczba < 0,
    !,
    Etykieta = ujemna.
klasyfikuj(Liczba, Etykieta) :-
    Liczba =:= 0,
    !,
    Etykieta = zero.
klasyfikuj(Liczba, dodatnia) :-
    Liczba > 0.

% ZADANIE nr 2. usun_pierwsze(+Elem, +Lista, -Wynik)
% ?- usun_pierwsze(a, [a,b,a,c,a], W).  % W = [b,a,c,a]
% ?- usun_pierwsze(x, [a,b,a,c,a], W).  % W = [a,b,a,c,a]

usun_pierwsze(_, [], []).
usun_pierwsze(Elem, [Elem|Ogon], Wynik) :-
    !,
    Wynik = Ogon.
usun_pierwsze(Elem, [Glowa|Ogon], [Glowa|Reszta]) :-
    usun_pierwsze(Elem, Ogon, Reszta).

% ZADANIE nr 3. usun_pierwsze_bez_cut(+Elem, +Lista, -Wynik)
% ?- usun_pierwsze_bez_cut(a, [a,b,a,c,a], W).  % W = [b,a,c,a]
% Przy znalezieniu elementu wersja z ! od razu zamyka wybór klauzuli.
% Bez ! można spróbować nawrotu (;), ale warunek Elem \= Glowa odrzuci
% próbę pominięcia dopasowanego elementu, więc drugiej odpowiedzi nie ma.

usun_pierwsze_bez_cut(_, [], []).
usun_pierwsze_bez_cut(Elem, [Elem|Ogon], Ogon).
usun_pierwsze_bez_cut(Elem, [Glowa|Ogon], [Glowa|Reszta]) :-
    Elem \= Glowa,
    usun_pierwsze_bez_cut(Elem, Ogon, Reszta).


% DRZEWA SYNTAKTYCZNE

% Wspólne rozpoznawanie operatorów i ich poddrzew.
operator_drzewa(plus(Lewy, Prawy), plus, Lewy, Prawy).
operator_drzewa(minus(Lewy, Prawy), minus, Lewy, Prawy).
operator_drzewa(razy(Lewy, Prawy), razy, Lewy, Prawy).
operator_drzewa(dziel(Lewy, Prawy), dziel, Lewy, Prawy).

% ZADANIE nr 1. statystyki_drzewa(+Drzewo, -LiczbaOperatorow, -LiczbaLisci)
% ?- statystyki_drzewa(plus(stala(2), razy(zmienna(x), stala(3))), O, L).
% O = 2, L = 3.

statystyki_drzewa(stala(_), 0, 1).
statystyki_drzewa(zmienna(_), 0, 1).
statystyki_drzewa(Drzewo, LiczbaOperatorow, LiczbaLisci) :-
    operator_drzewa(Drzewo, _, Lewy, Prawy),
    statystyki_drzewa(Lewy, OperatoryLewe, LiscieLewe),
    statystyki_drzewa(Prawy, OperatoryPrawe, LisciePrawe),
    LiczbaOperatorow is 1 + OperatoryLewe + OperatoryPrawe,
    LiczbaLisci is LiscieLewe + LisciePrawe.

% ZADANIE nr 2. oblicz(+Drzewo, +Srodowisko, -Wynik)
% ?- oblicz(plus(stala(2), razy(zmienna(x), stala(3))), [wartosc(x,4)], W).
% W = 14.
% ?- oblicz(zmienna(x), [], W).                       % false
% ?- oblicz(dziel(stala(1), stala(0)), [], W).         % false

oblicz(Drzewo, Srodowisko, Wynik) :-
    oblicz_drzewo(Drzewo, stale, Srodowisko, _, Wynik).

% ZADANIE nr 3. zmienne_w_drzewie(+Drzewo, -Nazwy)
% Kolejność odpowiada pierwszym wystąpieniom w drzewie od lewej do prawej.
% ?- zmienne_w_drzewie(plus(zmienna(y), razy(zmienna(x), zmienna(y))), Z).
% Z = [y,x].
% ?- zmienne_w_drzewie(minus(stala(7), stala(3)), Z).  % Z = []

zmienne_w_drzewie(Drzewo, Nazwy) :-
    findall(Nazwa, sciezka_do_zmiennej(Drzewo, Nazwa, _), Wystapienia),
    list_to_set(Wystapienia, Nazwy).

% ZADANIE nr 4. oblicz_z_wczytywaniem(+Drzewo, +Srodowisko, -Wynik)
% ?- oblicz_z_wczytywaniem(plus(zmienna(x),
%        razy(zmienna(x), zmienna(y))), [wartosc(y,2)], W).
% Po wpisaniu 4. pojawi się W = 12. Pytanie o x pojawi się tylko raz.

oblicz_z_wczytywaniem(Drzewo, Srodowisko, Wynik) :-
    oblicz_drzewo(Drzewo, wczytaj, Srodowisko, _, Wynik).

oblicz_drzewo(stala(Liczba), _, Srodowisko, Srodowisko, Liczba) :-
    number(Liczba).
oblicz_drzewo(zmienna(Nazwa), Tryb, Srodowisko, NoweSrodowisko, Wynik) :-
    pobierz_wartosc(Nazwa, Tryb, Srodowisko, NoweSrodowisko, Wynik).
oblicz_drzewo(Drzewo, Tryb, Srodowisko, NoweSrodowisko, Wynik) :-
    operator_drzewa(Drzewo, Operator, Lewy, Prawy),
    oblicz_drzewo(Lewy, Tryb, Srodowisko, PoLewym, WartoscLewa),
    oblicz_drzewo(Prawy, Tryb, PoLewym, NoweSrodowisko, WartoscPrawa),
    wykonaj_dzialanie(Operator, WartoscLewa, WartoscPrawa, Wynik).

pobierz_wartosc(Nazwa, Tryb, Srodowisko, NoweSrodowisko, Wynik) :-
    (   memberchk(wartosc(Nazwa, Zapisana), Srodowisko)
    ->  number(Zapisana),
        Wynik = Zapisana,
        NoweSrodowisko = Srodowisko
    ;   Tryb == wczytaj,
        format('Podaj wartość zmiennej ~w (zakończ kropką): ', [Nazwa]),
        flush_output,
        read(Wczytana),
        number(Wczytana),
        NoweSrodowisko = [wartosc(Nazwa, Wczytana)|Srodowisko],
        Wynik = Wczytana
    ).

wykonaj_dzialanie(plus, Lewa, Prawa, Wynik) :-
    Wynik is Lewa + Prawa.
wykonaj_dzialanie(minus, Lewa, Prawa, Wynik) :-
    Wynik is Lewa - Prawa.
wykonaj_dzialanie(razy, Lewa, Prawa, Wynik) :-
    Wynik is Lewa * Prawa.
wykonaj_dzialanie(dziel, Lewa, Prawa, Wynik) :-
    Prawa =\= 0,
    Wynik is Lewa / Prawa.

% ZADANIE nr 5. sciezka_do_zmiennej(+Drzewo, +Nazwa, -Sciezka)
% ?- sciezka_do_zmiennej(plus(zmienna(x), razy(stala(3), zmienna(x))), x, S).
% S = [lewo] ; S = [prawo,prawo].
% ?- sciezka_do_zmiennej(zmienna(x), x, S), length(S, Glebokosc).
% S = [], Glebokosc = 0.

sciezka_do_zmiennej(zmienna(Nazwa), Nazwa, []).
sciezka_do_zmiennej(Drzewo, Nazwa, [Kierunek|DalszaSciezka]) :-
    operator_drzewa(Drzewo, _, Lewy, Prawy),
    (   Kierunek = lewo, Poddrzewo = Lewy
    ;   Kierunek = prawo, Poddrzewo = Prawy
    ),
    sciezka_do_zmiennej(Poddrzewo, Nazwa, DalszaSciezka).

% ZADANIE nr 6. uprosc(+Drzewo, -Uproszczone)
% Obliczamy działania na stałych i usuwamy neutralne 0 i 1.
% Gdy mianownik uprości się do zera, zachowujemy dzielenie w drzewie.
% ?- uprosc(plus(razy(stala(1), zmienna(x)), plus(stala(3), stala(5))), U).
% U = plus(zmienna(x), stala(8)).

uprosc(stala(Liczba), stala(Liczba)).
uprosc(zmienna(Nazwa), zmienna(Nazwa)).
uprosc(Drzewo, Uproszczone) :-
    operator_drzewa(Drzewo, Operator, Lewy, Prawy),
    uprosc(Lewy, ProstszeLewe),
    uprosc(Prawy, ProstszePrawe),
    uprosc_wezel(Operator, ProstszeLewe, ProstszePrawe, Uproszczone).

uprosc_wezel(Operator, Lewy, Prawy, Uproszczone) :-
    (   Lewy = stala(Lewa), Prawy = stala(Prawa),
        wykonaj_dzialanie(Operator, Lewa, Prawa, Wynik)
    ->  Uproszczone = stala(Wynik)
    ;   element_neutralny(Operator, Lewy, Prawy, Prostsze)
    ->  Uproszczone = Prostsze
    ;   operator_drzewa(Uproszczone, Operator, Lewy, Prawy)
    ).

element_neutralny(plus, stala(0), Drzewo, Drzewo).
element_neutralny(plus, Drzewo, stala(0), Drzewo).
element_neutralny(minus, Drzewo, stala(0), Drzewo).
element_neutralny(razy, stala(1), Drzewo, Drzewo).
element_neutralny(razy, Drzewo, stala(1), Drzewo).


% GRAFY

:- multifile krawedz/2, krawedz/3.
:- dynamic krawedz/2, krawedz/3.

% Przykładowe fakty

krawedz(a, b).
krawedz(a, b).
krawedz(a, c).
krawedz(b, d).
krawedz(c, d).
krawedz(d, b).

krawedz(a, b, 4).
krawedz(a, c, 1).
krawedz(b, d, 3).
krawedz(c, d, 2).
krawedz(d, b, 1).

% ZADANIE nr 1. stopien_wyjsciowy(+W, -N) i stopien_wejsciowy(+W, -N)
% ?- stopien_wyjsciowy(a, N). % N = 2 (mimo powtórzonej krawędzi a -> b)
% ?- stopien_wejsciowy(a, N). % N = 0

stopien_wyjsciowy(W, N) :-
    sasiedzi_wyjsciowi(W, Sasiedzi),
    length(Sasiedzi, N).

stopien_wejsciowy(W, N) :-
    findall(Sasiad, krawedz(Sasiad, W), Wszystkie),
    list_to_set(Wszystkie, Sasiedzi),
    length(Sasiedzi, N).

sasiedzi_wyjsciowi(W, Sasiedzi) :-
    findall(Sasiad, krawedz(W, Sasiad), Wszystkie),
    list_to_set(Wszystkie, Sasiedzi).

% ZADANIE nr 2. sciezka_bez(+Start, +Cel, +Zakazany, -Trasa) 
% jest w oddzielnym pliku .txt

% ZADANIE nr 3. sciezka_przez(+Start, +Cel, +Posredni, -Trasa)
% ?- sciezka_przez(a, d, b, T).  % T = [a,b,d]
% ?- sciezka_przez(a, d, a, T).  % T = [a,b,d] ; T = [a,c,d]

sciezka_przez(Start, Cel, Posredni, Trasa) :-
    prosta_sciezka(Start, Cel, [Start], Trasa),
    memberchk(Posredni, Trasa).

prosta_sciezka(Cel, Cel, _, [Cel]).
prosta_sciezka(Biezacy, Cel, Odwiedzone, [Biezacy|DalszaTrasa]) :-
    Biezacy \== Cel,
    sasiedzi_wyjsciowi(Biezacy, Sasiedzi),
    member(Nastepny, Sasiedzi),
    \+ memberchk(Nastepny, Odwiedzone),
    prosta_sciezka(Nastepny, Cel, [Nastepny|Odwiedzone], DalszaTrasa).

% ZADANIE nr 4. najtansza_sciezka(+Start, +Cel, -Trasa, -Koszt)
% Przy remisie zwracana jest pierwsza z tras odkrytych w kolejności faktów.
% ?- najtansza_sciezka(a, d, T, K).  % T = [a,c,d], K = 3
% ?- najtansza_sciezka(a, a, T, K).  % T = [a], K = 0
% ?- najtansza_sciezka(d, a, T, K).  % false

najtansza_sciezka(Start, Cel, Trasa, Koszt) :-
    findall(K-Tr,
            kosztowa_sciezka(Start, Cel, [Start], 0, Tr, K),
            [Pierwsza|Pozostale]),
    wybierz_najtansza(Pozostale, Pierwsza, Koszt-Trasa).

wybierz_najtansza([], Najlepsza, Najlepsza).
wybierz_najtansza([Koszt-Trasa|Pozostale], KosztDotad-TrasaDotad, Najlepsza) :-
    (   Koszt < KosztDotad
    ->  Kandydat = Koszt-Trasa
    ;   Kandydat = KosztDotad-TrasaDotad
    ),
    wybierz_najtansza(Pozostale, Kandydat, Najlepsza).

kosztowa_sciezka(Cel, Cel, _, Koszt, [Cel], Koszt).
kosztowa_sciezka(Biezacy, Cel, Odwiedzone, KosztDotad,
                [Biezacy|DalszaTrasa], Koszt) :-
    Biezacy \== Cel,
    krawedz(Biezacy, Nastepny, KosztKrawedzi),
    \+ memberchk(Nastepny, Odwiedzone),
    NowyKoszt is KosztDotad + KosztKrawedzi,
    kosztowa_sciezka(Nastepny, Cel, [Nastepny|Odwiedzone], NowyKoszt,
                    DalszaTrasa, Koszt).
