---- MODULE Functions1 ----
\* Lecture 03 -- functions: dictionaries with a fixed set of keys.
EXTENDS Integers, TLC

Squares == [n \in 1..5 |-> n * n]          \* keys 1..5, value n*n

\* A structure is a function whose keys are strings.
Grades == [ann |-> 5, ben |-> 3, cem |-> 6, dia |-> 6]

Students    == DOMAIN Grades
Passed      == {s \in Students : Grades[s] >= 4}
TopStudents == {s \in Students : \A t \in Students : Grades[t] <= Grades[s]}
OneTop      == CHOOSE s \in Students : \A t \in Students : Grades[t] <= Grades[s]

(*--algorithm playground
begin
  Check:
    assert Squares[3] = 9;
    assert DOMAIN Squares = 1..5;
    assert Grades["ben"] = 3;
    assert Grades.ben = 3;                   \* same thing, structure syntax
    assert Students = {"ann", "ben", "cem", "dia"};
    assert {Grades[s] : s \in Students} = {3, 5, 6};
    assert Passed = {"ann", "cem", "dia"};
    assert TopStudents = {"cem", "dia"};
    assert OneTop \in {"cem", "dia"};
    assert [b \in BOOLEAN |-> ~b][TRUE] = FALSE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
