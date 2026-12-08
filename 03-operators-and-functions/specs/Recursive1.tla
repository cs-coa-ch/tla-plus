---- MODULE Recursive1 ----
\* Lecture 03 -- RECURSIVE operators: announce first, then define.
EXTENDS Integers, Sequences, FiniteSets, TLC

RECURSIVE Fact(_)
Fact(n) == IF n = 0 THEN 1 ELSE n * Fact(n - 1)

RECURSIVE Sum(_)
Sum(s) == IF s = <<>> THEN 0 ELSE Head(s) + Sum(Tail(s))

\* Sum of f[x] for all x in the set S: take any element, add the rest.
RECURSIVE SumOf(_, _)
SumOf(S, f) == IF S = {} THEN 0
               ELSE LET e == CHOOSE y \in S : TRUE
                    IN  f[e] + SumOf(S \ {e}, f)

Grades  == [ann |-> 5, ben |-> 3, cem |-> 6, dia |-> 6]
Total   == SumOf(DOMAIN Grades, Grades)
Average == Total \div Cardinality(DOMAIN Grades)

\* Pitfall: summing the SET of grades loses the duplicate 6.
Values  == {Grades[s] : s \in DOMAIN Grades}
Wrong   == SumOf(Values, [v \in Values |-> v])

(*--algorithm playground
begin
  Check:
    assert Fact(5) = 120;
    assert Sum(<<1, 2, 3, 4>>) = 10;
    assert Total = 20;
    assert Average = 5;
    assert Values = {3, 5, 6};
    assert Wrong = 14;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
