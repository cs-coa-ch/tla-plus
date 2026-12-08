---- MODULE Transfer6_Race ----
\* Lecture 01, step 6 -- two transfers run at the same time.
\* Each one alone is affordable, but checking and withdrawing are
\* separate steps: a classic check-then-act race condition.
EXTENDS Integers

(*--algorithm transfer
variables
  alice = 5,
  bob = 5;

process Wire \in 1..2              \* NEW: two copies of this process
  variables amount \in 1..5;       \* each copy has its own amount
begin
  CheckFunds:
    if alice >= amount then
      Withdraw:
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
