- use_module(library(readutil)).
:- ['../../utils.pl'].

find_password(File) :-
    read_to_list(File, List),
    rotate(List, 50, 0, Count),
    writeln(Count).


rotate([], Position, Count, Out) :- Out = Count.

rotate([Action | List], Position, Count, Out) :-
    sub_string(Action, 0, 1, _, Direction), sub_string(Action, 1, _, 0, AmountString),
    number_string(Amount, AmountString),
    (Direction == "L" -> DirAmount is Amount * -1 ; DirAmount = Amount),
    NewPosition is Position + DirAmount,
    (Direction == "L" -> 
        Prev is ceiling(Position/100), Next is ceiling(NewPosition/100)
    ;
        Prev is floor(Position/100), Next is floor(NewPosition/100)
    ),
    NewCount is Count + abs(Prev - Next),
    format("PreviousPost: ~w, NewPos: ~w, PrevCheck: ~w, NextCheck: ~w NewCount: ~w~n", [Position, NewPosition, Prev, Next, NewCount]),
    rotate(List, NewPosition, NewCount, Out).


:- find_password('data.txt').