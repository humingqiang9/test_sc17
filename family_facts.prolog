% База фактов о семье (Family facts in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(catherine).
female(diana).
female(ella).

% Родители
parent(alex, bob).      % alex - родитель bob
parent(alex, catherine). % alex - родитель catherine
parent(anna, bob).      % anna - родитель bob
parent(anna, catherine). % anna - родитель catherine
parent(bob, david).     % bob - родитель david
parent(bob, ella).      % bob - родитель ella
parent(beth, david).    % beth - родитель david
parent(beth, ella).     % beth - родитель ella
parent(charlie, diana). % charlie - родитель diana
parent(catherine, diana). % catherine - родитель diana

% Предикаты для определения отца и матери
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикаты для определения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Brother, Sibling) :- male(Brother), sibling(Brother, Sibling).
sister(Sister, Sibling) :- female(Sister), sibling(Sister, Sibling).

% Предикаты для определения бабушек и дедушек
grandparent(GrandParent, GrandChild) :- parent(GrandParent, Parent), parent(Parent, GrandChild).
grandfather(GrandFather, GrandChild) :- male(GrandFather), grandparent(GrandFather, GrandChild).
grandmother(GrandMother, GrandChild) :- female(GrandMother), grandparent(GrandMother, GrandChild).

% Предикаты для определения детей
child(Child, Parent) :- parent(Parent, Child).
son(Son, Parent) :- male(Son), parent(Parent, Son).
daughter(Daughter, Parent) :- female(Daughter), parent(Parent, Daughter).