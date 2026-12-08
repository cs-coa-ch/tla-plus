---- MODULE EvalNumbers ----
\* Lecture 02 -- "evaluate this expression": integers.
\* Every assert below is TRUE, so TLC reports no error.
\* Change a value on the right-hand side to see an assertion fail.
EXTENDS Integers, TLC

(*--algorithm eval_numbers
begin
  Eval:
    assert 2 + 3 * 4 = 14;        \* * before +
    assert (2 + 3) * 4 = 20;
    assert 7 - 10 = -3;           \* negative numbers are fine
    assert 7 \div 2 = 3;          \* integer division: no fractions
    assert 7 % 2 = 1;             \* remainder ("modulo")
    assert 2^10 = 1024;           \* power
    assert (-7) \div 2 = -4;      \* rounds DOWN, not towards zero
    assert (-7) % 2 = 1;          \* remainder is never negative
    print 6 * 7;                  \* print shows a value in the TLC output
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
