---- MODULE Capacity ----
\* Lecture 04 -- a module with a parameter (a CONSTANT).
\* Used by Halls.tla via  INSTANCE Capacity WITH Limit <- ...
EXTENDS Naturals

CONSTANT Limit             \* how many people fit in

IsFull(n) == n >= Limit
Fits(n)   == n \in 0..Limit
====
