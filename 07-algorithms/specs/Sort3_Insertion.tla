---- MODULE Sort3_Insertion ----
\* Lecture 07 -- a real insertion sort, checked against the strong spec.
EXTENDS Integers, Sequences, FiniteSets, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

IsSorted(s) == \A i, j \in 1..Len(s) : i < j => s[i] <= s[j]
Count(s, v) == Cardinality({i \in 1..Len(s) : s[i] = v})
IsPermutationOf(a, b) == \A v \in Values : Count(a, v) = Count(b, v)

(*--algorithm sort
variables
  input \in SeqsUpTo(Values, N),
  out = input, i = 2, j = 0;
begin
  Outer:
    while i <= Len(out) do
      j := i;
  Inner:
      \* move out[j] left until it is in place
      while j > 1 /\ out[j - 1] > out[j] do
        out := [out EXCEPT ![j-1] = out[j], ![j] = out[j-1]];
        j := j - 1;
      end while;
      i := i + 1;
    end while;
  Check:
    assert IsSorted(out) /\ IsPermutationOf(out, input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
