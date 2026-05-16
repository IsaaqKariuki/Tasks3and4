% ===================================
% FAMILY TREE - DECLARATION OF FACTS
% ===================================

% FCATS ABOUT THE GENDER
male(john). % A fact that john is a male
male(james).
male(isaaq).
male(smith).
male(brian).
female(agneta).
female(natasha).
female(vivian).
female(sharon).
female(lisa).

%FACTS ABOUT PARENT-CHILD RELATIONSHIPS
% PARENT(PARENT, CHILD) 
parent(john, james). % A fact that john is a parent of james
parent(john, natasha). % A fact that john is a parent of natasha
parent(agneta, james). % A fact that agneta is a parent of james
parent(agneta, natasha). % A fact that agneta is a parent of natasha
parent(james, isaaq). % A fact that james is a parent of isaaq
parent(vivian, isaaq).% A fact that vivian is a parent of isaaq
parent(james, sharon). % A fact that james is a parent of sharon
parent(vivian, sharon). % A fact that vivian is a parent of sharon
parent(natasha, brian). % A fact that natasha is a parent of brian
parent(smith, brian). % A fact that smith is a parent of brian  
parent(natasha, lisa). % A fact that natasha is a parent of lisa
parent(smith, lisa). % A fact that smith is a parent of lisa

% ===================================
% FAMILY TREE - DECLARATION OF RULES
% ===================================
% RULES ABOUT THE FAMILY RELATIONSHIPS
% Mother: X is mother of Y if X is female and a parent of Y
mother(X, Y) :- female(X), parent(X, Y).
% Father: X is father of Y if X is male and a parent of Y
father(X, Y) :- male(X), parent(X, Y).

% grandparent: X is grandparent of Y if X is a parent of Z and Z is a parent of Y
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

%grandchild: X is grandchild of Y if Y is a parent of Z and Z is a parent of X
grandchild(X, Y) :- parent(Y, Z), parent(Z, X).

%sibling: X is a sibling of Y if X and Y share at least one parent and X is not the same as Y
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

%brother: X is a brother of Y if X is a male and a sibling with Y
brother(X,Y):- male(X), sibling(X,Y).

%sister: X is a sister of Y if X is a female and a sibling with Y
sister(X,Y):- female(X), sibling(X,Y).

%aunt: X is an aunt of Y if X is a sister of Z and Z is a parent of Y
aunt(X,Y):- sister(X,Z), parent(Z,Y).

%uncle: X is an uncle of Y if X is a brother of Z and Z is a parent of Y
uncle(X,Y):- brother(X,Z), parent(Z,Y).

% cousin: X is a cousin of Y if X and Y are children of siblings
cousin(X,Y):- parent(Z,X), parent(W,Y), sibling(Z,W).

% comma(,) means AND, semicolon(;) means OR, \= means NOT EQUAL, :- means IF

