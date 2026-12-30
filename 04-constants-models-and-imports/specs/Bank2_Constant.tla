---- MODULE Bank2_Constant ----
\* Lecture 04 -- the same bank, but the number of accounts is a CONSTANT.
\* Its value is chosen in Bank2_Constant.cfg, not in the spec.
EXTENDS Integers

CONSTANT N              \* how many accounts the bank has

Accounts == 1..N

(*--algorithm bank
variables
  money = [a \in Accounts |-> 2];
begin
  Transfer:
    while TRUE do
      with from \in Accounts,
           to   \in Accounts \ {from},
           amt  \in 1..money[from] do
        money := [money EXCEPT ![from] = money[from] - amt,
                               ![to]   = money[to]   + amt];
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK      == money \in [Accounts -> 0..(2 * N)]
NobodyInDebt == \A a \in Accounts : money[a] >= 0
====
