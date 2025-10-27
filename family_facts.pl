% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(андрей).
male(олег).
male(михаил).
male(сергей).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).
female(дарья).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(ольга, андрей).
parent(ольга, екатерина).
parent(андрей, миша).
parent(анна, миша).
parent(олег, татьяна).
parent(екатерина, татьяна).

% Предикаты для определения отца и матери
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).

% Браки
married(иван, мария).
married(мария, иван).
married(пётр, анна).
married(анна, пётр).
married(андрей, дарья).
married(дарья, андрей).
married(олег, екатерина).
married(екатерина, олег).

% Возраст
age(иван, 70).
age(мария, 68).
age(пётр, 45).
age(ольга, 42).
age(анна, 40).
age(андрей, 38).
age(екатерина, 35).
age(дарья, 32).
age(михаил, 15).
age(татьяна, 12).
age(сергей, 8).

% Родственные отношения
grandfather(Grandfather, Grandchild) :- 
    parent(Grandfather, Parent), 
    parent(Parent, Grandchild), 
    male(Grandfather).

grandmother(Grandmother, Grandchild) :- 
    parent(Grandmother, Parent), 
    parent(Parent, Grandchild), 
    female(Grandmother).

sibling(X, Y) :- 
    parent(Z, X), 
    parent(Z, Y), 
    X \= Y.

brother(Brother, Sibling) :- 
    sibling(Brother, Sibling), 
    male(Brother).

sister(Sister, Sibling) :- 
    sibling(Sister, Sibling), 
    female(Sister).

uncle(Uncle, NieceNephew) :- 
    brother(Uncle, Parent), 
    parent(Parent, NieceNephew).

aunt(Aunt, NieceNephew) :- 
    sister(Aunt, Parent), 
    parent(Parent, NieceNephew).