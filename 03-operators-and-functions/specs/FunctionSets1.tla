---- MODULE FunctionSets1 ----
\* Lecture 03 -- [S -> T] is the set of ALL functions from S to T
\* ("all possible dictionaries with keys S and values in T").
EXTENDS Integers, Sequences, FiniteSets, TLC

Results == [{"ann", "ben"} -> {"pass", "fail"}]

\* The same set, built by hand from single functions (|->)
ResultsByHand == { [ann |-> "pass", ben |-> "pass"],
                   [ann |-> "pass", ben |-> "fail"],
                   [ann |-> "fail", ben |-> "pass"],
                   [ann |-> "fail", ben |-> "fail"] }

\* ... or shorter, with a map over both values
ResultsByMap == { [ann |-> a, ben |-> b] : a \in {"pass", "fail"}, b \in {"pass", "fail"} }

\* Structures have their own version: [field : set, ...]
AllMeetings == {m \in [from : 8..12, until : 8..12] : m.from < m.until}

\* All sequences of length 1, 2 or 3 with values in 1..3
SmallSeqs == UNION {[1..n -> 1..3] : n \in 1..3}

(*--algorithm playground
begin
  Check:
    assert Cardinality(Results) = 4;            \* 2 * 2
    assert [ann |-> "pass", ben |-> "fail"] \in Results;
    assert ResultsByHand = Results;
    assert ResultsByMap = Results;
    assert [s \in {"ann", "ben"} |-> "pass"] \in Results;   \* |-> is ONE function
    assert Cardinality([1..3 -> 1..3]) = 27;     \* 3 * 3 * 3
    assert <<1, 3, 2>> \in [1..3 -> 1..3];
    assert Cardinality([{"a", "b", "c"} -> BOOLEAN]) = 8;
    assert Cardinality([from : 8..12, until : 8..12]) = 25;
    assert Cardinality(AllMeetings) = 10;
    assert Cardinality(SmallSeqs) = 3 + 9 + 27;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
