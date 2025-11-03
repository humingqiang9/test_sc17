% База фактов о семье (Family Facts Database)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители
parent(alex, bob).      % alex - родитель bob
parent(anna, bob).      % anna - родитель bob
parent(alex, clara).    % alex - родитель clara
parent(anna, clara).    % anna - родитель clara
parent(bob, david).     % bob - родитель david
parent(beth, david).    % beth - родитель david
parent(bob, elena).     % bob - родитель elena
parent(beth, elena).    % beth - родитель elena

% Супруги
spouse(alex, anna).
spouse(anna, alex).
spouse(bob, beth).
spouse(beth, bob).

% Правила

% Родитель - это человек, у которого есть ребенок
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).

% Ребенок - это человек, у которого есть родитель
child(X, Y) :- parent(Y, X).

% Брат - это мужчина, имеющий общего родителя
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.

% Сестра - это женщина, имеющая общего родителя
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка - это мужчина, который является родителем родителя
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).

% Бабушка - это женщина, которая является родителем родителя
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).

% Дядя - это брат родителя
uncle(X, Z) :- male(X), parent(Y, Z), brother(X, Y).

% Тетя - это сестра родителя или жена дяди
aunt(X, Z) :- female(X), parent(Y, Z), sister(X, Y).
aunt(X, Z) :- female(X), uncle(Y, Z), spouse(X, Y).