% 定义父子关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系规则（与祖孙关系相同，只是查询角度不同）
grandchild(Z, X) :- grandparent(X, Z).

% 定义曾祖孙关系规则（扩展功能）
great_grandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).