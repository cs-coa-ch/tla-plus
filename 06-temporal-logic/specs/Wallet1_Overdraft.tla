---- MODULE Wallet1_Overdraft ----
\* Lecture 06 -- pay 4 as long as there is ANY money left: the balance drops below 0.
EXTENDS Integers

(*--algorithm wallet
variables
  balance = 10;
begin
  Pay:
    while balance > 0 do
      balance := balance - 4;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NotNegative       == balance >= 0      \* about ONE state
AlwaysNotNegative == []NotNegative     \* about ALL states of a behaviour
====
