---- MODULE Knapsack2_Greedy ----
\* Lecture 03 -- a greedy algorithm: always take the most valuable
\* remaining item if it still fits. Checked against the definition
\* for ONE hand-picked table of items.
EXTENDS Integers, FiniteSets, TLC

RECURSIVE SumOf(_, _)
SumOf(S, f) == IF S = {} THEN 0
               ELSE LET e == CHOOSE y \in S : TRUE
                    IN  f[e] + SumOf(S \ {e}, f)
Max(S) == CHOOSE x \in S : \A y \in S : y <= x

Capacity == 4
weight   == [tent |-> 2, food |-> 2, camera |-> 1]
value    == [tent |-> 3, food |-> 2, camera |-> 1]
Items    == DOMAIN weight

WeightOf(sel)   == SumOf(sel, weight)
ValueOf(sel)    == SumOf(sel, value)
Fits(sel)       == WeightOf(sel) <= Capacity
ValidSelections == {sel \in SUBSET Items : Fits(sel)}
BestValue       == Max({ValueOf(sel) : sel \in ValidSelections})

MostValuable(S) == CHOOSE i \in S : \A j \in S : value[j] <= value[i]

(*--algorithm greedy
variables
  remaining = Items,
  taken = {};
begin
  Pick:
    while remaining # {} do
      with item = MostValuable(remaining) do
        if Fits(taken \union {item}) then
          taken := taken \union {item};
        end if;
        remaining := remaining \ {item};
      end with;
    end while;
  Check:
    assert ValueOf(taken) = BestValue;    \* as good as the best selection?
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
