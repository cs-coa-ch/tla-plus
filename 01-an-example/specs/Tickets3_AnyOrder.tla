---- MODULE Tickets3_AnyOrder ----
\* Lecture 01, step 3 -- the size of the order is not fixed any more:
\* TLC tries every size from 1 to 5 (5 initial states).
EXTENDS Integers, TLC

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted \in 1..5;                 \* NEW: any order from 1 to 5 tickets
begin
  Book:
    if wanted <= free then
      free := free - wanted;
      sent := sent + wanted;
    end if;
  Check:
    assert free >= 0;
    assert free + sent = 4;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
