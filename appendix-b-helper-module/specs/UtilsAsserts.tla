---- MODULE UtilsAsserts ----
\* Appendix B -- the same kind of test as an assert-only spec.
\* Every short sequence is a separate INITIAL STATE. If an assert fails,
\* the error trace shows exactly which sequence broke it.
EXTENDS Integers, Sequences, TLC, Utils

SmallSeqs == {<<>>} \union UNION {[1..n -> 0..2] : n \in 1..3}

(*--algorithm utils_asserts
variables s \in SmallSeqs;
begin
  Check:
    assert SumSeq(Reverse(s)) = SumSeq(s);
    assert IsSorted(s) => Len(s) = 0 \/ Head(s) = Min(Range(s));
    assert \A x \in Range(s) : Count(s, x) >= 1;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
