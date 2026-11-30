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


























/*bodziec(dzwonek).
bodziec(szept).
bodziec(lampa).
kanal(dzwonek, sluch).
kanal(szept, sluch).
kanal(lampa, wzrok).
natezenie(dzwonek, glosny).
natezenie(szept, cichy).
natezenie(lampa, jasny).*/
    
/*posiada(anna, ksiazka("Tolkien", "Hobbit")).
posiada(marek, ksiazka(diuna, herbert)).*/

owoc(jablko).
owoc(gruszka).
owoc(sliwka).
