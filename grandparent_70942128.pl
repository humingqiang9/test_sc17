% 祖孙关系规则 (Grandparent relationship in Prolog)

% parent(X, Y): X is the parent of Y
% grandparent(X, Z): X is the grandparent of Z

grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 示例事实 (Sample facts for testing)
% parent(john, mary).
% parent(mary, ann).
% parent(john, tom).
% parent(tom, bob).
