---- MODULE Dup3_SortedOnly ----
\* Lecture 07 -- the neighbour check is correct IF the input is sorted.
\* We make that a precondition and only feed sorted inputs.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

HasDup(s) == \E i, j \in 1..Len(s) : i # j /\ s[i] = s[j]

\* precondition
IsSorted(s) == \A i, j \in 1..Len(s) : i < j => s[i] <= s[j]

(*--algorithm duplicates
variables
  input \in {s \in SeqsUpTo(Values, N) : IsSorted(s)},
  i = 2,
  found = FALSE;
begin
  Loop:
    while i <= Len(input) do
      if input[i] = input[i - 1] then
        found := TRUE;
      end if;
      i := i + 1;
    end while;
  Check:
    assert found = HasDup(input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
