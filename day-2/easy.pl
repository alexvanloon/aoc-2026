:- use_module(library(readutil)).
:- ['../utils.pl'].

color_value('r', 1).
color_value('o', 2).
color_value('y', 3).
color_value('g', 4).
color_value('b', 5).
color_value('v', 6).



travel(File) :-
    read_file_to_string(File, Content, []),
    string_chars(Content, Chars),
    writeln(Chars),
    move('r', Chars, 0, Out),
    writeln(Out).


move(Previous, [],  Count, Out) :- Out = Count.

move(Previous, [Previous | List], Count, Out) :-
  NewCount is Count + 6,
  move(Previous, List, NewCount, Out).

move(Previous, [Next | List], Count, Out) :-
  color_value(Previous, PreviousValue), color_value(Next, NextValue),
  PreviousValue < NextValue,
  format("Previous: ~w:~w Next: ~w:~w Count: ~w ~n", [Previous, PreviousValue, Next, NextValue, Count ]),
  NewCount is Count + NextValue - PreviousValue,
  move(Next, List, NewCount, Out).
  
move(Previous, [Next | List], Count, Out) :-
  color_value(Previous, PreviousValue), color_value(Next, NextValue),
  PreviousValue > NextValue,
  format("Previous: ~w:~w Next: ~w:~w Count: ~w ~n", [Previous, PreviousValue, Next, NextValue, Count ]),
  NewCount is Count + 6 - PreviousValue + NextValue,
  move(Next, List, NewCount, Out).


:- travel('data.txt').