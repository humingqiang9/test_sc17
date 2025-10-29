% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины (Females)
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родители (Parents)
% иван является отцом для петра и ольги
parent(иван, петр).
parent(иван, ольга).

% мария является матерью для петра и ольги
parent(мария, петр).
parent(мария, ольга).

% сергей является отцом для анны
parent(сергей, анна).

% ольга является матерью для анны
parent(ольга, анна).

% петр является отцом для екатерину
parent(петр, екатерина).

% анна является матерью для екатерину
parent(анна, екатерина).

% андрей является отцом для татьяны
parent(андрей, татьяна).

% екатерина является матерью для татьяны
parent(екатерина, татьяна).

% Правила (Rules)
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).

% Брат и сестра (Brother and sister)
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка и бабушка (Grandfather and grandmother)
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя (Uncle) - брат родителя
uncle(X, Z) :- male(X), parent(Y, Z), brother(X, Y).

% Тетя (Aunt) - сестра родителя или жена дяди
aunt(X, Z) :- female(X), parent(Y, Z), sister(X, Y).