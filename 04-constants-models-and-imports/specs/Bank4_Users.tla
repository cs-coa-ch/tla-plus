---- MODULE Bank4_Users ----
\* Lecture 04 -- accounts are named by MODEL VALUES instead of numbers.
\* The .cfg says  Users = {u1, u2, u3}.
EXTENDS Integers, FiniteSets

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

TypeOK      == money \in [Users -> 0..(2 * Cardinality(Users))]
NobodyInDebt == \A u \in Users : money[u] >= 0
====
