---- MODULE Tickets1_Basic ----
\* Lecture 01, step 1 -- one order for a fixed number of concert tickets.
EXTENDS Integers, TLC   \* TLC is needed for `assert`

(*--algorithm tickets
variables
  free = 4,       \* tickets the box office still has
  sent = 0,       \* tickets e-mailed to customers
  wanted = 4;     \* how many tickets Mia orders
begin
  Book:
    free := free - wanted;
    sent := sent + wanted;
  Check:
    assert free + sent = 4;   \* no ticket lost, none invented
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
