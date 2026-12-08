---- MODULE Counter ----
\* Appendix C -- a counter 0, 1, 2, 3, 0, 1, ... in raw TLA+.
EXTENDS Integers

VARIABLE x

Init  == x = 0
Inc   == x < 3 /\ x' = x + 1
Reset == x = 3 /\ x' = 0
Next  == Inc \/ Reset

TypeOK == x \in 0..3
====
