% Prolog predicate to check if a number is even
% Usage: is_even(Number)
is_even(N) :-
    N mod 2 =:= 0.

% Example usage:
% ?- is_even(4).  % returns true
% ?- is_even(5).  % returns false