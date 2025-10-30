% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系规则
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系规则
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 定义性别示例事实
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 定义祖先关系的递归规则（更通用的关系）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).