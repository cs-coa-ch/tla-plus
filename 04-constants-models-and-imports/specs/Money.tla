---- MODULE Money ----
\* Lecture 04 -- our own little module. It has no variables and no
\* algorithm: just definitions that other specs can EXTENDS.
EXTENDS Integers

\* Sum of f[x] over all x in the set S.
RECURSIVE SumOver(_, _)
SumOver(f, S) ==
  IF S = {} THEN 0
  ELSE LET x == CHOOSE y \in S : TRUE
       IN  f[x] + SumOver(f, S \ {x})

\* Total money in a "balance function" such as [u \in Users |-> 2].
Total(f) == SumOver(f, DOMAIN f)

\* The set of accounts holding the most money.
Richest(f) == {a \in DOMAIN f : \A b \in DOMAIN f : f[b] <= f[a]}
====
