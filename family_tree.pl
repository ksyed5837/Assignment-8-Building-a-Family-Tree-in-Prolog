/* =========================================================
   FAMILY TREE IN PROLOG
   ========================================================= */

:- discontiguous male/1.
:- discontiguous female/1.
:- discontiguous parent/2.

/* -------------------------
   BASIC FACTS
   ------------------------- */

/* Gender facts */
male(john).
male(paul).
male(mark).
male(james).
male(luke).
male(leo).

female(mary).
female(linda).
female(susan).
female(anna).
female(emma).
female(nina).

/* Parent facts */
parent(john, paul).
parent(mary, paul).

parent(john, linda).
parent(mary, linda).

parent(paul, mark).
parent(susan, mark).

parent(paul, anna).
parent(susan, anna).

parent(linda, james).

parent(mark, luke).

parent(anna, emma).

parent(james, leo).

parent(luke, nina).

/* -------------------------
   DERIVED RELATIONSHIPS
   ------------------------- */

father(F, C) :-
    parent(F, C),
    male(F).

mother(M, C) :-
    parent(M, C),
    female(M).

child(C, P) :-
    parent(P, C).

grandparent(GP, GC) :-
    parent(GP, P),
    parent(P, GC).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(B, X) :-
    sibling(B, X),
    male(B).

sister(S, X) :-
    sibling(S, X),
    female(S).

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

/* -------------------------
   RECURSIVE LOGIC
   ------------------------- */

ancestor(A, D) :-
    parent(A, D).

ancestor(A, D) :-
    parent(A, X),
    ancestor(X, D).

descendant(D, A) :-
    ancestor(A, D).