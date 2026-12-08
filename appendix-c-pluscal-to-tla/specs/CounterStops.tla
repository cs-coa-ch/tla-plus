---- MODULE CounterStops ----
\* Appendix C -- a counter that stops at 3. In raw TLA+ there is no "Done":
\* when no action is possible, TLC reports a deadlock.
EXTENDS Integers

VARIABLE x

Init == x = 0
Next == x < 3 /\ x' = x + 1

TypeOK == x \in 0..3
====
