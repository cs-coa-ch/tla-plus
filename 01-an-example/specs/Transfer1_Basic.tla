---- MODULE Transfer1_Basic ----
\* Lecture 01, step 1 -- Alice sends Bob a fixed amount of money.
EXTENDS Integers, TLC   \* TLC is needed for `assert`

(*--algorithm transfer
variables
  alice = 5,      \* Alice's balance
  bob = 5,        \* Bob's balance
  amount = 5;     \* how much Alice sends
begin
  Transfer:
    alice := alice - amount;
    bob := bob + amount;
  Check:
    assert alice + bob = 10;   \* no money created or destroyed
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
