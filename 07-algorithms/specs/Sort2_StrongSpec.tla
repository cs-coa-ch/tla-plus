---- MODULE Sort2_StrongSpec ----
\* Lecture 07 -- a STRONG spec: sorted AND a permutation of the input.
\* The cheat is caught.
EXTENDS Integers, Sequences, FiniteSets, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

IsSorted(s) == \A i, j \in 1..Len(s) : i < j => s[i] <= s[j]

\* how often does v occur in s?
Count(s, v) == Cardinality({i \in 1..Len(s) : s[i] = v})

\* same elements, same number of times, maybe in another order
IsPermutationOf(a, b) == \A v \in Values : Count(a, v) = Count(b, v)

(*--algorithm sort
variables
  input \in SeqsUpTo(Values, N),
  out = input;
begin
  Sort:
    out := <<>>;
  Check:
    assert IsSorted(out) /\ IsPermutationOf(out, input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
