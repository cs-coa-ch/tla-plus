---- MODULE Stack2_Laws ----
\* Lecture 08 -- "laws" of a data structure, checked for ALL stacks
\* with ASSUME (TLC checks them before it starts). One law is wrong.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

Stacks == SeqsUpTo(Values, N)
Push(st, x) == <<x>> \o st
Top(st)     == Head(st)
Pop(st)     == Tail(st)

\* law 1: what you push is on top
ASSUME \A st \in Stacks, x \in Values : Top(Push(st, x)) = x
\* law 2: push then pop gives back the old stack
ASSUME \A st \in Stacks, x \in Values : Pop(Push(st, x)) = st
\* law 3 (WRONG on purpose): push x, push y, pop -> y is on top?
ASSUME \A st \in Stacks, x, y \in Values :
         Top(Pop(Push(Push(st, x), y))) = y

(*--algorithm nothing
begin
  Nothing:
    skip;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
