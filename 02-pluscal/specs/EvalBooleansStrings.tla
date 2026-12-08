---- MODULE EvalBooleansStrings ----
\* Lecture 02 -- "evaluate this expression": booleans and strings.
\* Every assert below is TRUE, so TLC reports no error.
EXTENDS Integers, TLC

(*--algorithm eval_booleans_strings
variables
  sunny = TRUE,
  name = "Alice";
begin
  Eval:
    \* booleans: TRUE and FALSE
    assert (3 < 5) = TRUE;
    assert (2 = 3) = FALSE;
    assert 2 /= 3;                \* /= means "not equal"
    assert 2 # 3;                 \* # is another way to write /=
    assert sunny = TRUE;
    assert sunny;                 \* the same, shorter
    \* strings: in double quotes, compared with = and /=
    assert name = "Alice";
    assert name /= "alice";       \* case matters
    assert "" /= " ";             \* the empty string is not a space
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
