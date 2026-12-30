---- MODULE Tickets4_Invariant ----
\* Lecture 01, step 4 -- the checks move out of the algorithm
\* and become invariants, checked by TLC in EVERY state.
EXTENDS Integers

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted \in 1..5;
begin
  Book:
    if wanted <= free then
      free := free - wanted;
      sent := sent + wanted;
    end if;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Never promise more tickets than there are.
NotOversold == free >= 0

\* Every ticket is either still free or already sent.
NoneMissing == free + sent = 4
====
