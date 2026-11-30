% Zadanie nr 1

klasyfikuj(Liczba, ujemna):- Liczba < 0, !.
klasyfikuj(Liczba, zero):- Liczba =:= 0, !.
klasyfikuj(Liczba, dodatnia):- Liczba > 0, !.

% Zadanie nr 2

usun_pierwsze(_, [], []).
usun_pierwsze(Elem, [Elem|Ogon], Ogon) :-
!.
usun_pierwsze(Elem, [Glowa|Ogon], [Glowa|Reszta]) :-
usun_pierwsze(Elem, Ogon, Reszta).

% Zadanie nr 3

usun_pierwsze_bez_cut(_, [], []).
usun_pierwsze_bez_cut(Elem, [Elem|Ogon], Ogon).
usun_pierwsze_bez_cut(Elem, [Glowa|Ogon], [Glowa|Reszta]) :-
Elem \= Glowa,
usun_pierwsze_bez_cut(Elem, Ogon, Reszta).

% zapytanie: usun_pierwsze_bez_cut(Elem, Ogon, Reszta).

% 1. Drzewa syntaktyczne

oblicz(stala(X), X).
oblicz(plus(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA + WynikB.
       
oblicz(razy(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA * WynikB.
       
oblicz(minus(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA - WynikB.

oblicz(dziel(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA / WynikB.

% predykat "zmienna"

oblicz(zmienna(_), X):-read(X).
oblicz(stala(X), X).
oblicz(plus(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA + WynikB.
       
oblicz(razy(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA * WynikB.
       
oblicz(minus(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA - WynikB.

oblicz(dziel(A,B), Wynik):-
       oblicz(A, WynikA),
       oblicz(B, WynikB),
       Wynik is WynikA / WynikB.

% zapytanie: 
Tree = plus(
           stala(2),
           razy(
               	dziel(
                    zmienna(x),
               	stala(5)
            ),
				stala(5)
            )),
oblicz(Tree, Wynik).


% 1. Grafy

krawedz(a, b, 2).
krawedz(a, c, 1).
krawedz(c, b, 3).
krawedz(b, a, 3).
krawedz(b, d, 4).

sciezka(X, X, [X], _, 0). 
sciezka(X, Y, [X|Wynik], Odwiedzone, Waga):- 
	krawedz(X, Z, PrzejscieWaga), 
    \+ member(Z, Odwiedzone), 
    sciezka(Z, Y, Wynik, [Z|Odwiedzone], WagaReszta),
    Waga is WagaReszta + PrzejscieWaga. 

% 2. Grafy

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
*/
% 1. stopien_wyjsciowy(+W, -N) i stopien_wejsciowy(+W, -N)
% ?- stopien_wyjsciowy(a, N). % N = 2 (mimo powtórzonej krawędzi a -> b)
% ?- stopien_wejsciowy(a, N). % N = 0
stopien_wyjsciowy(W, N) :-
sasiedzi_wyjsciowi(W, Sasiedzi),
length(Sasiedzi, N).
stopien_wejsciowy(W, N) :-
findall(Sasiad, krawedz(Sasiad, W), Wszystkie),
list_to_set(Wszystkie, Sasiedzi),








