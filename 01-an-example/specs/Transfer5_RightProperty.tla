---- MODULE Transfer5_RightProperty ----
\* Lecture 01, step 5 (fixed) -- the right properties for a transfer
\* that takes two steps:
\*   * in every state: no money is ever CREATED   (invariant)
\*   * at the end:     no money was LOST           (assert)
EXTENDS Integers, TLC

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount \in 1..6;
begin
  Withdraw:
    if alice >= amount then
      alice := alice - amount;
      Deposit:
        bob := bob + amount;
    end if;
  Check:                           \* must be labelled: the `if` above contains a label
    assert alice + bob = 10;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoOverdrafts ==
  /\ alice >= 0
  /\ bob >= 0

NoMoneyCreated == alice + bob <= 10
====
