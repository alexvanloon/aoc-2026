:- use_module(library(readutil)).
:- ['../utils.pl'].

count_numbers(File) :-
    read_numbers_to_list(File, L),
    populate_dict(L, Out),
    sort_dict(Out, CountedResult),
    produce_output(CountedResult).


populate_dict(L, Out) :- populate_dict(L, new{}, Out).
populate_dict([], Dict, Dict).
populate_dict([Key |List], Dict, OutDict) :-
    update_counter(Dict, Key, Out),
    populate_dict(List, Out, OutDict).
  
update_counter(Dict, Key, Out) :-
    get_from_dict_or_default(Dict, Key, 0, Result),
    New is Result + 1,
    atom_string(AtomKey, Key),
    put_dict(AtomKey, Dict, New, Out).


sort_dict(Dict, Sorted_Output) :-
  dict_pairs(Dict, _, Out),
  merge_pairs(Out, Sorted_Output).


produce_output(Sorted_List) :-
    append([K1-X1, K2-X2, K3-X3], Rest, Sorted_List),
    atom_number(K1, I1),     atom_number(K2, I2),     atom_number(K3, I3), 
    Result is I1*I2*I3,
    writeln(Result).


:- count_numbers('data.txt').