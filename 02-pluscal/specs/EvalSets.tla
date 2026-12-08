---- MODULE EvalSets ----
\* Lecture 02 -- "evaluate this expression": sets.
\* Every assert below is TRUE, so TLC reports no error.
EXTENDS Integers, TLC

(*--algorithm eval_sets
variables
  colours = {"red", "green", "blue"};
begin
  Eval:
    assert {1, 2, 3} = {3, 2, 1};     \* order does not matter
    assert {1, 1, 2} = {1, 2};        \* duplicates disappear
    assert 2 \in {1, 2, 3};           \* "is an element of"
    assert 5 \notin {1, 2, 3};        \* "is not an element of"
    assert 1..4 = {1, 2, 3, 4};       \* a range is a set
    assert 3..1 = {};                 \* empty range = empty set
    assert "red" \in colours;
    assert "pink" \notin colours;
    assert {} /= {{}};                \* a set containing the empty set is not empty
    assert {1, 2} \in {{1, 2}, {3}};  \* sets can contain sets
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
