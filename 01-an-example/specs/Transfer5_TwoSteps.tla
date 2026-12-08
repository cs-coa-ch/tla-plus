---- MODULE Transfer5_TwoSteps ----
\* Lecture 01, step 5 -- withdrawing and depositing are two separate
\* steps. Between them the money is "in flight" and TotalMoney breaks.
EXTENDS Integers

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount \in 1..6;
begin
  Withdraw:
    if alice >= amount then
      alice := alice - amount;
      Deposit:                     \* NEW: a second label = a second step
        bob := bob + amount;
    end if;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoOverdrafts ==
  /\ alice >= 0
  /\ bob >= 0

TotalMoney == alice + bob = 10     \* too strict now!
====
