---- MODULE Except1 ----
\* Lecture 03 -- EXCEPT: a copy of a function with some keys changed.
EXTENDS Integers, TLC

Stock == [apple |-> 2, bread |-> 1, milk |-> 0]

(*--algorithm playground
begin
  Check:
    assert [Stock EXCEPT !["apple"] = 5] = [apple |-> 5, bread |-> 1, milk |-> 0];
    assert [Stock EXCEPT !["apple"] = @ - 1].apple = 1;   \* @ = old value
    assert [Stock EXCEPT !.bread = @ + 10].bread = 11;    \* structure syntax
    assert [Stock EXCEPT !["apple"] = 0, !["milk"] = 3]
             = [apple |-> 0, bread |-> 1, milk |-> 3];
    assert Stock.apple = 2;                               \* original unchanged
    assert [[n \in 1..3 |-> n * n] EXCEPT ![2] = 0] = <<1, 0, 9>>;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
