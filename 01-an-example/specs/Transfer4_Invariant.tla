---- MODULE Transfer4_Invariant ----
\* Lecture 01, step 4 -- the checks move out of the algorithm
\* and become invariants, checked by TLC in EVERY state.
EXTENDS Integers

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount \in 1..6;
begin
  Transfer:
    if alice >= amount then
      alice := alice - amount;
      bob := bob + amount;
    end if;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Invariants: must hold in every reachable state.
NoOverdrafts ==
  /\ alice >= 0
  /\ bob >= 0

TotalMoney == alice + bob = 10
====
