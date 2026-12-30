---- MODULE Bank3_Assume ----
\* Lecture 04 -- the bank with an ASSUME: which values of N make sense?
\* The .cfg deliberately sets N = 1, so TLC stops before checking anything.
\* Change it to N = 3 and the model passes again.
EXTENDS Integers

CONSTANT N              \* how many accounts the bank has

ASSUME N \in Nat /\ N >= 2   \* a transfer needs two different accounts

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
