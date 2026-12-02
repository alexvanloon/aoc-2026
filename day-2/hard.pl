:- use_module(library(readutil)).
:- ['../utils.pl'].

color_value('r', 1, r).
color_value('o', 2, o).
color_value('y', 3, y).
color_value('g', 4, g).
color_value('b', 5, b).
color_value('v', 6, v).

init_counter_dict(Dict) :-
    Dict = tag{r:0, o:0, y:0, g:0, b:0, v:0}.

travel(File) :-
    read_file_to_string(File, Content, []),
    string_chars(Content, Chars),
    count(Chars, DictOut),
    writeln(DictOut),
    build_distance([r,v,b,g,y,o], DictOut, Out),
    writeln(Out).


count(List, Out) :- init_counter_dict(Dict), count(List, Dict, Out).

count([Item | List], Dict,Out) :-
    color_value(Item, _, ItemAtom),
    NewValue is Dict.get(ItemAtom) +1,
    DictOut = Dict.put(ItemAtom, NewValue),
    count(List, DictOut, Out).

count([], Dict, Out) :- Out = Dict.


build_distance([r | List], Dict, Out) :-
    Distance is Dict.get(r) * 6,
    format("Item: ~w, Count: ~w, InitDistance: ~w, Distance: ~w~n", [r, Dict.get(r), 0, Distance]),
    build_distance(List, r, Dict, Distance, Out).

build_distance([], Previous, Dict, Distance, Out) :- Out = Distance.

build_distance([Item | List], Previous, Dict, Distance, Out) :-
    Count = Dict.get(Item),
    init_distance(Item, Previous, InitDistance),
    (Count>0 -> (
        NewDistance is Distance + (Count-1) *6 + InitDistance, NewPrevious = Item)
    ; 
       ( NewDistance = Distance, NewPrevious = Previous )
    ),
    format("Item: ~w, Count: ~w, InitDistance: ~w, Distance: ~w~n", [Item, Count, InitDistance, NewDistance]),
    build_distance(List, NewPrevious, Dict, NewDistance, Out).

init_distance(Item, Previous, Out) :-
   color_value(_, ItemValue, Item), color_value(_, PreviousValue, Previous),
   (ItemValue > PreviousValue -> 
       (Out is ItemValue - PreviousValue )
       ; (Out is 6 + ItemValue - PreviousValue)
    ).
     

:- travel('data.txt').