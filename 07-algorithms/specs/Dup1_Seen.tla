---- MODULE Dup1_Seen ----
\* Lecture 07 -- does a sequence contain a duplicate?
\* HOW: remember every value we have seen in a set.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

\* WHAT: two different positions hold the same value
HasDup(s) == \E i, j \in 1..Len(s) : i # j /\ s[i] = s[j]

(*--algorithm duplicates
variables
  input \in SeqsUpTo(Values, N),
  seen = {},
  i = 1,
  found = FALSE;
begin
  Loop:
    while i <= Len(input) /\ ~found do
      if input[i] \in seen then
        found := TRUE;
      else
        seen := seen \union {input[i]};
      end if;
      i := i + 1;
    end while;
  Check:
    assert found = HasDup(input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
