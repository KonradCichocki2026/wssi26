% Zadanie 1. Śledzenie wnioskowania w tył

% ?- r(X).  % X = b.
% ?- s(X).  % X = b.

p(a).
p(b).
q(b).
q(c).

r(X) :-
    p(X),
    q(X).

s(X) :-
    q(X),
    !,
    p(X).

% Zadanie 2. Klasyfikacja zwierząt

% a) - c)

% ?- jest_to(Z, tygrys).  % Z = tygrys.

% a) Fakty
ma_sierc(gepard).
ma_sierc(tygrys).
ma_sierc(zyrafa).

daje_mleko(gepard).
daje_mleko(tygrys).
daje_mleko(zyrafa).

ma_piora(pingwin).
ma_piora(albatros).

lata(albatros).

je_mieso(gepard).
je_mieso(tygrys).
je_mieso(pingwin).
je_mieso(albatros).

ma_czarne_pasy(tygrys).
ma_ciemne_cetki(gepard).
dluga_szyja(zyrafa).

% b) Reguły ogólne
ssak(X) :- ma_sierc(X), daje_mleko(X).
ptak(X) :- ma_piora(X).
drapieznik(X) :- je_mieso(X).

% c) Reguły identyfikacji
jest_to(X, gepard) :-
    ssak(X), drapieznik(X), ma_ciemne_cetki(X).

jest_to(X, tygrys) :-
    ssak(X), drapieznik(X), ma_czarne_pasy(X).

jest_to(X, zyrafa) :-
    ssak(X), dluga_szyja(X).

jest_to(X, pingwin) :-
    ptak(X), \+ lata(X).

jest_to(X, albatros) :-
    ptak(X), lata(X).


% Zadanie 3. Wnioskowanie w przód z zatrzymaniem po osiągnięciu celu
% ?- wnioskuj_w_przod(czytanie_ksiazki).

% a)

:- dynamic fakt/1.

fakt(pada_deszcz).
fakt(niski_budzet).

regula(aktywnosc_w_domu, [pada_deszcz]).
regula(czytanie_ksiazki, [aktywnosc_w_domu, niski_budzet]).
regula(gra_planszowa, [aktywnosc_w_domu, niski_budzet]).
regula(wyjscie_do_kina, [aktywnosc_w_domu, wysoki_budzet]).
regula(spacer, [slonecznie, niski_budzet]).
regula(wycieczka_w_gory, [slonecznie, wysoki_budzet]).


% b)

% wnioskuj_w_przod(+Cel), gdzie Cel jest nazwą szukanego faktu.

wnioskuj_w_przod(Cel) :-
    fakt(Cel),
    !.
wnioskuj_w_przod(Cel) :-
    regula(NowyFakt, Przeslanki),
    \+ fakt(NowyFakt),
    spelnione(Przeslanki),
    !,
    assertz(fakt(NowyFakt)),
    format('Wyprowadzono nowy fakt: ~w~n', [NowyFakt]),
    wnioskuj_w_przod(Cel).

spelnione([]).
spelnione([Fakt|Reszta]) :-
    fakt(Fakt),
    spelnione(Reszta).

% Predykat przyjmuje nazwę szukanego faktu. 
% Każde wywołanie zaczyna od sprawdzenia fakt(Cel). 
% Jeżeli celu jeszcze brakuje, druga klauzula wybiera 
% pierwszą regułę ze spełnionymi przesłankami i nową konkluzją. 
% Po dopisaniu konkluzji kolejne wywołanie od razu sprawdza cel, 
% przed wyborem następnej reguły. 
% Po wyczerpaniu możliwych wniosków 
% zapytanie o nieosiągnięty cel zwraca false.

?- wnioskuj_w_przod(czytanie_ksiazki).
Wyprowadzono nowy fakt: aktywnosc_w_domu
Wyprowadzono nowy fakt: czytanie_ksiazki
true.

?- fakt(gra_planszowa).
false.

% Przesłanki reguły dla gra_planszowa są już spełnione, 
% ale silnik zatrzymał się po dodaniu czytanie_ksiazki. 
% Fakty dopisane przez assertz/1 są dostępne 
% w kolejnych zapytaniach tej samej sesji.


% Zadanie 4. Osiągalność w grafie zawierającym cykl
% ?- sciezka(a, d).  % false.
% ?- sciezka(a, a).  % true.

% b)

krawedz(a, b).
krawedz(b, c).
krawedz(c, a).

sciezka(X, Y) :-
    sciezka(X, Y, [X]).

% Krawędź końcowa może domknąć cykl.

sciezka(X, Y, _) :-
    krawedz(X, Y).

sciezka(X, Y, Odwiedzone) :-
    krawedz(X, Nastepny),
    \+ memberchk(Nastepny, Odwiedzone),
    sciezka(Nastepny, Y, [Nastepny|Odwiedzone]).
