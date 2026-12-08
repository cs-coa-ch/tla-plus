---- MODULE MR1_Sum ----
\* Lecture 11, step 1 -- the reference: what is the right answer?
\* A single process adds up a list of numbers, one element per step.
\* We check it against SumSeq, a one-line recursive definition of "the sum".
EXTENDS Integers, Sequences, TLC

CONSTANTS Size, MaxValue

\* All inputs we want to try: every sequence of length Size over 0..MaxValue.
PossibleInputs == [1..Size -> 0..MaxValue]

\* THE SPEC: "the sum of a sequence" (what, not how).
RECURSIVE SumSeq(_)
SumSeq(s) == IF Len(s) = 0 THEN 0 ELSE Head(s) + SumSeq(Tail(s))

(*--algorithm sum
variables
  input \in PossibleInputs,
  total = 0,
  i = 1;
begin
  Add:
    while i <= Size do
      total := total + input[i];
      i := i + 1;
    end while;
  Check:
    assert total = SumSeq(input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
