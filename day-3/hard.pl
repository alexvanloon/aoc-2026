:- use_module(library(readutil)).
:- ['../utils.pl'].
:- dynamic tree/2.

find_squares(File) :-
    retractall(tree(_,_)),
    read_file_to_string(File, Content, []),
    split_string(Content, "\n", "\n", L),
    populate(L, 0),
    findall((P1, P2), square(P1,P2), Out),   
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

line(X1-Y1, X2-Y2) :-
  tree(X1,Y1), tree(X2,Y2),
  X2>X1,
  Y2>=Y1.

square(X1-Y1, X2-Y2) :-
  line(X1-Y1,X2-Y2),
  X3 is X1 - Y2 + Y1, Y3 is Y1 + X2 - X1,
  X4 is X3 + X2-X1, Y4 is Y3 + Y2 - Y1,
  tree(X3,Y3),tree(X4,Y4).

:- find_squares('data.txt').

