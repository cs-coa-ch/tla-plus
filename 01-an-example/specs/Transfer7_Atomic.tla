---- MODULE Transfer7_Atomic ----
\* Lecture 01, step 7 -- the fix: checking and withdrawing happen in
\* ONE step (one label), so no other transfer can sneak in between.
EXTENDS Integers

(*--algorithm transfer
variables
  alice = 5,
  bob = 5;

process Wire \in 1..2
  variables amount \in 1..5;
begin
  CheckAndWithdraw:                \* check + withdraw: one atomic step
    if alice >= amount then
      alice := alice - amount;
      Deposit:
        bob := bob + amount;
    end if;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoOverdrafts ==
  /\ alice >= 0
  /\ bob >= 0

NoMoneyCreated == alice + bob <= 10
====
