---- MODULE Door ----
\* Appendix C -- a door that can be opened, closed, locked and unlocked.
\* A state machine: raw TLA+ is a natural fit (one action per transition).

VARIABLES open, locked

vars == << open, locked >>

Init   == open = FALSE /\ locked = FALSE

Open   == ~open /\ ~locked /\ open' = TRUE   /\ UNCHANGED locked
Close  == open             /\ open' = FALSE  /\ UNCHANGED locked
Lock   == ~open /\ ~locked /\ locked' = TRUE /\ UNCHANGED open
Unlock == locked           /\ locked' = FALSE /\ UNCHANGED open

Next == Open \/ Close \/ Lock \/ Unlock

Spec == Init /\ [][Next]_vars

TypeOK             == open \in BOOLEAN /\ locked \in BOOLEAN
NeverOpenAndLocked == ~(open /\ locked)
====
