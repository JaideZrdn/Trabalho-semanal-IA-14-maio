% Solucao do Exercicio 21.1 - Modificando os exemplos

% Carrega o motor do MINIHYPER
:- consult('mini_hyper.pl').

% Background knowledge
backliteral(parent(X,Y),[X,Y]).
backliteral(male(X),[X]).
backliteral(female(X),[X]).

prolog_predicate(parent(_,_)).
prolog_predicate(male(_)).
prolog_predicate(female(_)).

parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).
parent(pat, eve).

male(tom).
male(bob).
male(jim).
female(pam).
female(liz).
female(ann).
female(pat).
female(eve).

% Exemplos Positivos mantidos
ex(has_daughter(tom)). 
ex(has_daughter(bob)).
ex(has_daughter(pat)).

% Exemplos Negativos modificados
% Removido nex(has_daughter(pam)) para o teste do exercicio 21.1
nex(has_daughter(jim)).

% Hipotese inicial
start_hyp([[has_daughter(X)]/[X]]).