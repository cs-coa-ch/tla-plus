---- MODULE Bank5_Symmetry ----
\* Lecture 04 -- the same bank, plus a symmetry set:
\* the users are interchangeable, so TLC needs to look at only one state
\* out of each group of "renamed" states.
EXTENDS Integers, FiniteSets, TLC     \* TLC provides Permutations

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

\* All ways of renaming the users. Used in the .cfg as  SYMMETRY Symm
Symm == Permutations(Users)
====
