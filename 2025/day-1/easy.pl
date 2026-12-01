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
    (NewPosition mod 100 =:= 0 -> NewCount is Count + 1 ; NewCount is Count),
    rotate(List, NewPosition, NewCount, Out).


:- find_password('data.txt').