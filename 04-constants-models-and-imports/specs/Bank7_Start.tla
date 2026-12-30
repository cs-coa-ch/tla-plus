---- MODULE Bank7_Start ----
\* Lecture 04 -- every user has their own starting balance. Start is a
\* FUNCTION, which a .cfg cannot write down: see MC_Bank7_RichAndPoor.tla.
EXTENDS Integers

CONSTANTS
  Users,          \* the account holders
  Start           \* [Users -> Nat], the starting balance of each user

ASSUME \A u \in Users : Start[u] >= 0

(*--algorithm bank
variables
  money = Start;
begin
  Transfer:
    while TRUE do
      with from \in {u \in Users : money[u] > 0},
           to   \in Users \ {from},
           amt  \in 1..money[from] do
        money := [money EXCEPT ![from] = @ - amt, ![to] = @ + amt];
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NobodyInDebt == \A u \in Users : money[u] >= 0
====
