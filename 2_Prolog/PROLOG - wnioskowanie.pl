% 2 a

% Zwierzeta posiadajace siersc
ma_sierc(gepard).
ma_sierc(tygrys).
ma_sierc(zyrafa).

% Zwierzeta dajace mleko
daje_mleko(gepard).
daje_mleko(tygrys).
daje_mleko(zyrafa).

% Zwierzeta posiadajace piora
ma_piora(pingwin).
ma_piora(albatros).

% Zwierzeta latajace
lata(albatros).

% Zwierzeta miesozerne
je_mieso(gepard).
je_mieso(tygrys).
je_mieso(pingwin).
je_mieso(albatros).

% Cechy charakterystyczne
ma_czarne_pasy(tygrys).
ma_ciemne_cetki(gepard).
dluga_szyja(zyrafa).

% bbbbbbbbbbbbbbbbbb

% Klasyfikacja ssakow
ssak(X) :- ma_sierc(X).
ssak(X) :- daje_mleko(X), \+ ma_sierc(X).

% Klasyfikacja ptakow
ptak(X) :- ma_piora(X).

% Klasyfikacja drapieznikow
drapieznik(X) :- je_mieso(X).

% ?- ssak(X).
% ?- ptak(X).
% ?- drapieznik(tygrys).
% ?- drapieznik(zyrafa).

% ccccccccccccccc

% Gepard
jest_to(X, gepard) :-
    ssak(X),
    drapieznik(X),
    ma_ciemne_cetki(X).

% Tygrys
jest_to(X, tygrys) :-
    ssak(X),
    drapieznik(X),
    ma_czarne_pasy(X).

% Zyrafa
jest_to(X, zyrafa) :-
    ssak(X),
    dluga_szyja(X).

% Pingwin
jest_to(X, pingwin) :-
    ptak(X),
    \+ lata(X).

% Albatros
jest_to(X, albatros) :-
    ptak(X),
    lata(X).







