---- MODULE Max1_OneInput ----
\* Lecture 07 -- WHAT vs HOW, checked for ONE input only.
\* The loop has an off-by-one bug, but this particular input hides it.
EXTENDS Integers, Sequences, TLC

\* WHAT: m is the maximum of s
\*   (it occurs in s, and no element of s is larger)
IsMaxOf(m, s) ==
  /\ \E i \in 1..Len(s) : s[i] = m
  /\ \A i \in 1..Len(s) : s[i] <= m

(*--algorithm max
variables
  input = <<3, 1, 4, 1, 2>>,
  result = input[1],
  i = 2;
begin
  \* HOW: walk through the sequence, remember the largest so far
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
