% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, alice).
parent(mary, bob).
parent(tom, lisa).
parent(tom, mike).
parent(alice, sarah).
parent(bob, david).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖父或祖母关系（统称祖父母）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系（统称孙辈）
grandchild(Z, X) :- grandparent(X, Z).

% 定义男性和女性的基本事实
male(john).
male(tom).
male(bob).
male(mike).
male(david).

female(mary).
female(alice).
female(lisa).
female(sarah).