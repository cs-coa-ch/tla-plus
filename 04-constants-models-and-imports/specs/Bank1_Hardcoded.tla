---- MODULE Bank1_Hardcoded ----
\* Lecture 04 -- a bank with exactly three accounts.
\* A clerk keeps moving money between accounts, forever.
\* The number 3 is hard-coded in FOUR places. What if we want 5 accounts?
EXTENDS Integers

(*--algorithm bank
variables
  money = [a \in 1..3 |-> 2];   \* every account starts with 2 CHF
begin
  Transfer:
    while TRUE do
      with from \in 1..3,
           to   \in (1..3) \ {from},
           amt  \in 1..money[from] do
        money := [money EXCEPT ![from] = money[from] - amt,
                               ![to]   = money[to]   + amt];
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK      == money \in [1..3 -> 0..6]
NobodyInDebt == \A a \in 1..3 : money[a] >= 0
====
