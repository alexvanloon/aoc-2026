:- use_module(library(readutil)).
:- ['../utils.pl'].
:- dynamic tree/2.

find_squares(File) :-
    retractall(open(_,_)),
    retractall(tree(_,_)),
    read_file_to_string(File, Content, []),
    split_string(Content, "\n", "\n", L),
    populate(L, 0),
    findall((P1, P2, P3, P4), square(P1, P2, P3, P4), Out),
    length(Out, Length),
    writeln(Length).
    


populate([], Y).

populate([Row | List], Y):-
    string_chars(Row, Chars),
    forall(nth0(X, Chars, Item),
       (Item=='#' ->(assertz(tree(X,Y)));true)
    ),
    NewY is Y +1,
    populate(List, NewY).

line(X1-Y, X2-Y) :-
  tree(X1,Y), tree(X2,Y),
  X2 > X1.

square(X1-Y1, X2-Y1, X1-Y2, X2-Y2) :-
  line(X1-Y1,X2-Y1),
  line(X1-Y2,X2-Y2),
  Y2 > Y1,
  X2 - X1 =:= Y2 - Y1.




:- find_squares('data.txt').

