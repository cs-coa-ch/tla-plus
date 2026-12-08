---- MODULE Knapsack1_Definition ----
\* Lecture 03 -- the knapsack problem, defined step by step.
\* Which items do we pack so that the backpack is not too heavy
\* and the total value is as large as possible?
EXTENDS Integers, FiniteSets, TLC

\* --- helpers from earlier in this lecture -------------------------
RECURSIVE SumOf(_, _)
SumOf(S, f) == IF S = {} THEN 0
               ELSE LET e == CHOOSE y \in S : TRUE
                    IN  f[e] + SumOf(S \ {e}, f)
Max(S) == CHOOSE x \in S : \A y \in S : y <= x

\* --- the data (hard-coded; lecture 4 turns these into CONSTANTS) ---
Capacity == 4                                     \* kg
weight   == [tent |-> 2, food |-> 2, camera |-> 1]
value    == [tent |-> 3, food |-> 2, camera |-> 1]
Items    == DOMAIN weight

\* --- the definition -----------------------------------------------
Selections      == SUBSET Items                   \* every way to pack
WeightOf(sel)   == SumOf(sel, weight)
ValueOf(sel)    == SumOf(sel, value)
Fits(sel)       == WeightOf(sel) <= Capacity
ValidSelections == {sel \in Selections : Fits(sel)}
BestValue       == Max({ValueOf(sel) : sel \in ValidSelections})
BestSelection   == CHOOSE sel \in ValidSelections : ValueOf(sel) = BestValue

(*--algorithm playground
begin
  Check:
    assert Items = {"tent", "food", "camera"};
    assert Cardinality(Selections) = 8;
    assert WeightOf({"tent", "camera"}) = 3;
    assert ValueOf({"tent", "camera"}) = 4;
    assert Fits(Items) = FALSE;                   \* 5 kg is too heavy
    assert Cardinality(ValidSelections) = 7;
    assert BestValue = 5;
    assert BestSelection = {"tent", "food"};
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
