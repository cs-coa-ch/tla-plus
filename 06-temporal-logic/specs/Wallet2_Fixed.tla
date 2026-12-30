---- MODULE Wallet2_Fixed ----
\* Lecture 06 -- pay 4 only if there are at least 4 left: the balance is never negative.
EXTENDS Integers

(*--algorithm wallet
variables
  balance = 10;
begin
  Pay:
    while balance >= 4 do
      balance := balance - 4;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NotNegative       == balance >= 0      \* about ONE state
AlwaysNotNegative == []NotNegative     \* about ALL states of a behaviour
NeverGrows        == [][balance' <= balance]_balance  \* about every STEP
====
