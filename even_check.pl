% Prolog predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Alternative implementation with explicit check for odd numbers
is_even_alt(N) :-
    0 is N mod 2.

% Example usage:
% ?- is_even(4).  % returns true
% ?- is_even(5).  % returns false