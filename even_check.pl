% Prolog predicate to check if a number is even
% even(X) succeeds if X is an even number

even(X) :-
    integer(X),           % Ensure X is an integer
    X mod 2 =:= 0.       % Check if remainder when divided by 2 is 0

% Alternative implementation using recursion for non-negative integers
% even(0).
% even(X) :-
%     X > 0,
%     X1 is X - 2,
%     even(X1).