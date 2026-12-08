---- MODULE MaxSeq2_Negative ----
\* Lecture 03 -- the same algorithm, now also with negative numbers.
EXTENDS Integers, Sequences, TLC

Range(s) == {s[i] : i \in DOMAIN s}
Max(S)   == CHOOSE x \in S : \A y \in S : y <= x

\* every sequence of length 1..3 with values in -2..1
AllInputs == UNION {[1..n -> -2..1] : n \in 1..3}

(*--algorithm max
variables
  input \in AllInputs,
  i = 1,
  best = 0;
begin
  Loop:
    while i <= Len(input) do
      if input[i] > best then
        best := input[i];
      end if;
      i := i + 1;
    end while;
  Check:
    assert best = Max(Range(input));    \* the algorithm agrees with the definition
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
