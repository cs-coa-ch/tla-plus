---- MODULE Bank6_Module ----
\* Lecture 04 -- the bank uses our own module Money.tla (same folder).
\* New invariant: money is never created or destroyed.
EXTENDS Integers, FiniteSets, Money

CONSTANT Users          \* the account holders

ASSUME Cardinality(Users) >= 2

(*--algorithm bank
variables
  money = [u \in Users |-> 2];
begin
  Transfer:
    while TRUE do
      with from \in Users,
           to   \in Users \ {from},
           amt  \in 1..money[from] do
        money := [money EXCEPT ![from] = money[from] - amt,
                               ![to]   = money[to]   + amt];
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK         == money \in [Users -> 0..(2 * Cardinality(Users))]
MoneyConserved == Total(money) = 2 * Cardinality(Users)   \* Total comes from Money.tla
====
