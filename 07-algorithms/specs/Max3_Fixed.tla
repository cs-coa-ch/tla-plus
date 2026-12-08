---- MODULE Max3_Fixed ----
\* Lecture 07 -- fixed loop. The check is written as an INVARIANT
\* ("whenever we are done, the result is right") instead of an assert.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

IsMaxOf(m, s) ==
  /\ \E i \in 1..Len(s) : s[i] = m
  /\ \A i \in 1..Len(s) : s[i] <= m

Pre(s) == Len(s) > 0

(*--algorithm max
variables
  input \in {s \in SeqsUpTo(Values, N) : Pre(s)},
  result = input[1],
  i = 2;
begin
  Loop:
    while i <= Len(input) do         \* fixed
      if input[i] > result then
        result := input[i];
      end if;
      i := i + 1;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* postcondition as an invariant: once finished, the result is correct
Correct == pc = "Done" => IsMaxOf(result, input)
====
