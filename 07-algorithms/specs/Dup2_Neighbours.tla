---- MODULE Dup2_Neighbours ----
\* Lecture 07 -- a "faster" duplicate check: only compare neighbours.
\* Works for some inputs, not for all.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

HasDup(s) == \E i, j \in 1..Len(s) : i # j /\ s[i] = s[j]

(*--algorithm duplicates
variables
  input \in SeqsUpTo(Values, N),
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
