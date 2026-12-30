---- MODULE Tickets5_RightProperty ----
\* Lecture 01, step 5 (fixed) -- the right properties for an order
\* that takes two steps:
\*   * in every state: no ticket is ever INVENTED   (invariant)
\*   * at the end:     no ticket was LOST           (assert)
EXTENDS Integers, TLC

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted \in 1..5;
begin
  Reserve:
    if wanted <= free then
      free := free - wanted;
      Send:
        sent := sent + wanted;
    end if;
  Check:                           \* must be labelled: the `if` above contains a label
    assert free + sent = 4;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Never promise more tickets than there are.
NotOversold == free >= 0

NoneInvented == free + sent <= 4
====
