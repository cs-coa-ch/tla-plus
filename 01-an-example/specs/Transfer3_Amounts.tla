---- MODULE Transfer3_Amounts ----
\* Lecture 01, step 3 -- the amount is not fixed any more:
\* TLC tries every amount from 1 to 6 (6 initial states).
EXTENDS Integers, TLC

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount \in 1..6;                 \* NEW: any amount from 1 to 6
begin
  Transfer:
    if alice >= amount then
      alice := alice - amount;
      bob := bob + amount;
    end if;
  Check:
    assert alice >= 0;
    assert alice + bob = 10;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
