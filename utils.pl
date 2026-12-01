read_numbers_to_list(File, L) :-
    read_file_to_string(File, Content, []),
    split_string(Content, "\n", "\n", L).


get_from_dict_or_default(Dict, Key, Default, Value) :-
    atom_string(AtomKey, Key),
    get_dict(AtomKey, Dict, Value) -> true ; Value = 0.



merge_pairs([X], Out) :-
    Out = [X].

merge_pairs([K1-X, K2-Y], Out) :-
    X > Y -> Out = [K2-Y, K1-X] ; Out = [K1-X, K2-Y].

merge_pairs(List, Out) :-
  take_half_list(List, FirstHalf, SecondHalf),
  merge_pairs(FirstHalf, OutLeft),
  merge_pairs(SecondHalf,OutRight),
  zip_pairs(OutLeft, OutRight, Out).


take_half_list(List, FirstHalf, SecondHalf) :-
  length(List, Length),
  HalfLength is Length//2,
  length(FirstHalf, HalfLength),
  append(FirstHalf, SecondHalf, List).

zip_pairs([], [], Acc, Out) :- Out = Acc.

zip_pairs(FirstHalf, [], Acc, Out) :- append(Acc, FirstHalf, Out).

zip_pairs([], SecondHalf, Acc, Out) :- append(Acc, SecondHalf, Out).

zip_pairs([K1-X| FirstHalf], [K2-Y | SecondHalf], Acc, Out) :-
    X>Y -> (append(Acc, [K2-Y], NewAcc), zip_pairs([K1-X | FirstHalf], SecondHalf, NewAcc, Out)) ; 
    (append(Acc, [K1-X], NewAcc), zip_pairs(FirstHalf, [K2-Y | SecondHalf], NewAcc, Out)).

zip_pairs(FirstHalf, SecondHalf, Out):- zip_pairs(FirstHalf, SecondHalf, [], Out).