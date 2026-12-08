---- MODULE UtilsTest ----
\* Appendix B -- unit tests for Utils, written as ASSUME statements.
\* TLC evaluates every ASSUME before it starts; a false one stops it with
\* "Assumption ... is false". The tiny algorithm is only there so that
\* TLC has a specification to run.
EXTENDS Integers, Sequences, Utils

\* ---- Max, Min, SumSet ----
ASSUME Max({3, 1, 2}) = 3
ASSUME Min({3, 1, 2}) = 1
ASSUME Max({-4, -7}) = -4
ASSUME Max({5}) = 5 /\ Min({5}) = 5
ASSUME SumSet({1, 2, 3}) = 6
ASSUME SumSet({}) = 0

\* ---- Range / ToSet ----
ASSUME Range(<<"a", "b", "a">>) = {"a", "b"}
ASSUME Range(<<>>) = {}
ASSUME ToSet(<<3, 3, 3>>) = {3}

\* ---- SumSeq ----
ASSUME SumSeq(<<1, 2, 3>>) = 6
ASSUME SumSeq(<<>>) = 0
ASSUME SumSeq(<<2, 2>>) = 4          \* SumSet({2, 2}) would be 2!

\* ---- Count ----
ASSUME Count(<<1, 2, 1, 1>>, 1) = 3
ASSUME Count(<<1, 2>>, 5) = 0

\* ---- IsSorted ----
ASSUME IsSorted(<<1, 2, 2, 5>>)
ASSUME ~IsSorted(<<2, 1>>)
ASSUME IsSorted(<<>>) /\ IsSorted(<<7>>)

\* ---- Remove ----
ASSUME Remove(<<"a", "b", "c">>, 1) = <<"b", "c">>
ASSUME Remove(<<"a", "b", "c">>, 2) = <<"a", "c">>
ASSUME Remove(<<"a", "b", "c">>, 3) = <<"a", "b">>
ASSUME Remove(<<"a">>, 1) = <<>>

\* ---- Reverse ----
ASSUME Reverse(<<1, 2, 3>>) = <<3, 2, 1>>

\* ---- properties, checked for ALL short sequences over 0..2 ----
SmallSeqs == {<<>>} \union UNION {[1..n -> 0..2] : n \in 1..3}

ASSUME \A s \in SmallSeqs : Reverse(Reverse(s)) = s
ASSUME \A s \in SmallSeqs : SumSeq(Reverse(s)) = SumSeq(s)
ASSUME \A s \in SmallSeqs : \A i \in 1..Len(s) : Len(Remove(s, i)) = Len(s) - 1
ASSUME \A s \in SmallSeqs : \A x \in 0..2 : Count(s, x) <= Len(s)
ASSUME \A s \in SmallSeqs : Len(s) > 0 => Max(Range(s)) \in Range(s)

(*--algorithm utils_test
begin
  Nothing:
    skip;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
