:- use_module(library(readutil)).
:- ['../utils.pl'].

find_sequences(File) :-
    read_file_to_string(File, Content, []),
    split_string(Content, "\n", "\n", L),
    maplist(find_sequence, L, Out),
    sum_list(Out, Sum),
    writeln(Sum).

find_sequence(Sequence, Length) :-
   string_length(Sequence, MaxLength),
   split_string(Sequence, "?", "?", Chars),
   fit_sequence(Sequence, "", 0, 1, MaxLength, Length).


fit_sequence(Sequence, Estimate, Index, MaxLength, MaxLength, Out):- Out = MaxLength.
fit_sequence(Sequence, Estimate, Index, MinLength, MaxLength, Out):- 
  string_length(Sequence, SeqLength),
  Index>= SeqLength,
  Out = MinLength.

fit_sequence(Sequence, Estimate, Index, MinLength, MaxLength, Out):- 
  sub_string( Sequence, Index ,1,_, SeqChar),
  EstimatIndex is mod(Index,MinLength),
  (sub_string(Estimate, EstimatIndex, 1, _, EstChar) -> NewEstimate = Estimate; string_concat(Estimate,SeqChar, NewEstimate), EstChar = SeqChar),
  NewIndex is Index+1, 
  format("Estimate: ~w, sequece: ~w, TestingLength: ~w, Sequence char: ~w, Estimate Char: ~w~n", [NewEstimate, Sequence, MinLength, SeqChar, EstChar]),
  compare(SeqChar, EstChar, NewEstimate, Index, Sequence, MinLength, MaxLength, Out).


compare(SeqChar, EstChar, Estimate, Index, Sequence, MinLength, MaxLength, Out) :-
 (SeqChar = EstChar ; SeqChar="?"),
  writeln("equal, moving on"),
  NewIndex is Index+1,
  fit_sequence(Sequence, Estimate, NewIndex, MinLength, MaxLength, Out).

compare(SeqChar, EstChar, Estimate,Index, Sequence, MinLength, MaxLength, Out) :-
  EstChar = "?",
  NewIndex is Index+1,
  writeln("questionmark replaced, moving on,"),
  EstimateIndex is mod(Index,MinLength),
  replace_char_at(Estimate, EstimateIndex, SeqChar, ReplacedEstimate),
  fit_sequence(Sequence, ReplacedEstimate, NewIndex, MinLength, MaxLength, Out).

compare(SeqChar, EstChar, Estimate, Index, Sequence, MinLength, MaxLength, Out) :-
    NewLength is MinLength+1,
    writeln("inequality detected, moving up"),
    fit_sequence(Sequence, "", 0, NewLength, MaxLength, Out).

replace_char_at(Str, Index, NewChar, Result):-
    format("str: ~w, Index: ~w, NewChar: ~w~n", [Str,Index,NewChar]),
    sub_string(Str, 0, Index, _, Before),
    StartAfter is Index + 1,
    sub_string(Str, StartAfter, _, 0, After),
    format("Before: ~w, NewChar: ~w, After: ~w~n", [Before, NewChar, After]),
    atomics_to_string([Before, NewChar, After], Result).
    

 



:- find_sequences("test.txt").


