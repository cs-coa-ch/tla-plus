---- MODULE Max2_AllInputs ----
\* Lecture 07 -- the same (buggy) algorithm, now checked for ALL
\* non-empty sequences of length <= N over the set Values.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

\* all sequences over S with length 0, 1, ..., n
SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

\* WHAT
IsMaxOf(m, s) ==
  /\ \E i \in 1..Len(s) : s[i] = m
  /\ \A i \in 1..Len(s) : s[i] <= m

\* precondition: the maximum of an empty sequence makes no sense
Pre(s) == Len(s) > 0

(*--algorithm max
variables
  input \in {s \in SeqsUpTo(Values, N) : Pre(s)},
  result = input[1],
  i = 2;
begin
  Loop:
    while i < Len(input) do          \* BUG: should be <=
      if input[i] > result then
        result := input[i];
      end if;
      i := i + 1;
    end while;
  Check:
    assert IsMaxOf(result, input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
