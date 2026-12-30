---- MODULE Tickets3_NoCheck ----
\* Lecture 01, step 3 (experiment) -- the same, but WITHOUT the `if`.
\* Only one of the five orders is a problem. TLC finds it.
EXTENDS Integers, TLC

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted \in 1..5;
begin
  Book:
    free := free - wanted;         \* no check any more!
    sent := sent + wanted;
  Check:
    assert free >= 0;              \* fails for wanted = 5
    assert free + sent = 4;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
