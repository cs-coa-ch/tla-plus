---- MODULE BinSearch2_Overflow ----
\* Lecture 07 -- the same binary search on a machine whose integers
\* stop at MaxInt. Every index fits (N <= MaxInt) -- but does lo + hi?
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N, MaxInt

ASSUME N <= MaxInt     \* the sequence itself fits into memory

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

IsSorted(s) == \A i, j \in 1..Len(s) : i < j => s[i] <= s[j]
SortedSeqs  == {s \in SeqsUpTo(Values, N) : IsSorted(s)}

Contains(s, t) == \E i \in 1..Len(s) : s[i] = t
IsCorrect(s, t, r) ==
  IF Contains(s, t) THEN r \in 1..Len(s) /\ s[r] = t
                    ELSE r = 0

(*--fair algorithm binsearch
variables
  seq \in SortedSeqs,
  target \in Values,
  lo = 1, hi = Len(seq), m = 0, result = 0;
begin
  Search:
    while lo <= hi /\ result = 0 do
      assert lo + hi <= MaxInt;           \* would the machine overflow?
      m := (lo + hi) \div 2;
      if seq[m] = target then
        result := m;
      elsif seq[m] < target then
        lo := m + 1;
      else
        hi := m - 1;
      end if;
    end while;
  Check:
    assert IsCorrect(seq, target, result);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
