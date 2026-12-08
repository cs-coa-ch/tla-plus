---- MODULE Sort1_Cheat ----
\* Lecture 07 -- a WEAK spec: "the output is sorted".
\* A cheating "sort" that throws the input away passes the check!
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

IsSorted(s) == \A i, j \in 1..Len(s) : i < j => s[i] <= s[j]

(*--algorithm sort
variables
  input \in SeqsUpTo(Values, N),
  out = input;
begin
  Sort:
    out := <<>>;        \* "sorted" -- by throwing everything away
  Check:
    assert IsSorted(out);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
