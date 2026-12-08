---- MODULE Transfer3_NoCheck ----
\* Lecture 01, step 3 (experiment) -- the same, but WITHOUT the `if`.
\* Only one of the six amounts is a problem. TLC finds it.
EXTENDS Integers, TLC

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount \in 1..6;
begin
  Transfer:
    alice := alice - amount;       \* no check any more!
    bob := bob + amount;
  Check:
    assert alice >= 0;             \* fails for amount = 6
    assert alice + bob = 10;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
