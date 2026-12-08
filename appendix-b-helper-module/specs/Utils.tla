---- MODULE Utils ----
\* Appendix B -- our own small utility module (instead of the book's "PT").
\* No variables, no algorithm: only operator definitions.
\* Use it with   EXTENDS Utils   (the file must be in the same folder).
\*
\* LOCAL INSTANCE: we need these modules here, but a spec that EXTENDS Utils
\* does NOT get them "for free" -- it must EXTENDS them itself if it wants them.
LOCAL INSTANCE Integers
LOCAL INSTANCE Sequences
LOCAL INSTANCE FiniteSets

\* ---- sets -----------------------------------------------------------

\* The largest / smallest element of a NON-EMPTY set of numbers.
Max(S) == CHOOSE x \in S : \A y \in S : y <= x
Min(S) == CHOOSE x \in S : \A y \in S : x <= y

\* The sum of a finite set of numbers.
RECURSIVE SumSet(_)
SumSet(S) ==
  IF S = {} THEN 0
  ELSE LET x == CHOOSE y \in S : TRUE
       IN  x + SumSet(S \ {x})

\* ---- sequences ------------------------------------------------------

\* The set of values that appear in a sequence.  Range(<<1,2,1>>) = {1,2}
Range(seq) == {seq[i] : i \in DOMAIN seq}

\* Another popular name for the same thing.
ToSet(seq) == Range(seq)

\* The sum of a sequence of numbers.  SumSeq(<<1,2,3>>) = 6
RECURSIVE SumSeq(_)
SumSeq(seq) ==
  IF Len(seq) = 0 THEN 0
  ELSE Head(seq) + SumSeq(Tail(seq))

\* How often x appears in seq.  Count(<<1,2,1>>, 1) = 2
Count(seq, x) == Cardinality({i \in DOMAIN seq : seq[i] = x})

\* Is the sequence in ascending order (duplicates allowed)?
IsSorted(seq) == \A i \in 1..(Len(seq) - 1) : seq[i] <= seq[i + 1]

\* The sequence without its i-th element.  Remove(<<"a","b","c">>, 2) = <<"a","c">>
Remove(seq, i) == SubSeq(seq, 1, i - 1) \o SubSeq(seq, i + 1, Len(seq))

\* The sequence backwards.  Reverse(<<1,2,3>>) = <<3,2,1>>
Reverse(seq) == [i \in 1..Len(seq) |-> seq[Len(seq) - i + 1]]
====
