---- MODULE Knapsack3_AllInputs ----
\* Lecture 03 -- the same greedy algorithm, checked for ALL item tables:
\* every weight in 1..4 and every value in 1..3 for each item.
\* weight and value are now variables, so the operators that use them
\* move into the `define` block.
EXTENDS Integers, FiniteSets, TLC

RECURSIVE SumOf(_, _)
SumOf(S, f) == IF S = {} THEN 0
               ELSE LET e == CHOOSE y \in S : TRUE
                    IN  f[e] + SumOf(S \ {e}, f)
Max(S) == CHOOSE x \in S : \A y \in S : y <= x

Capacity == 4
Items    == {"tent", "food", "camera"}

(*--algorithm greedy
variables
  weight \in [Items -> 1..4],          \* 4^3 = 64 weight tables
  value  \in [Items -> 1..3],          \* 3^3 = 27 value tables
  remaining = Items,
  taken = {};
define
  WeightOf(sel)   == SumOf(sel, weight)
  ValueOf(sel)    == SumOf(sel, value)
  Fits(sel)       == WeightOf(sel) <= Capacity
  ValidSelections == {sel \in SUBSET Items : Fits(sel)}
  BestValue       == Max({ValueOf(sel) : sel \in ValidSelections})
  MostValuable(S) == CHOOSE i \in S : \A j \in S : value[j] <= value[i]
end define;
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
    assert ValueOf(taken) = BestValue;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
