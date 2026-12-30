---- MODULE Tickets2_Check ----
\* Lecture 01, step 2 -- accept an order only if enough tickets are free.
EXTENDS Integers, TLC

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted = 4;
begin
  Book:
    if wanted <= free then         \* NEW: enough tickets?
      free := free - wanted;
      sent := sent + wanted;
    end if;
  Check:
    assert free >= 0;              \* NEW: not oversold
    assert free + sent = 4;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
