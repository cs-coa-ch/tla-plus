---- MODULE UtilsTestFail ----
\* Appendix A -- what a FAILING test looks like.
\* RemoveBuggy is a first attempt at Remove with an off-by-one mistake.
\* TLC stops immediately: "Assumption ... is false".
EXTENDS Integers, Sequences

RemoveBuggy(seq, i) == SubSeq(seq, 1, i) \o SubSeq(seq, i + 1, Len(seq))

ASSUME RemoveBuggy(<<"a", "b", "c">>, 2) = <<"a", "c">>

(*--algorithm utils_test_fail
begin
  Nothing:
    skip;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
