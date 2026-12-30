---- MODULE Tickets5_TwoSteps ----
\* Lecture 01, step 5 -- reserving and sending are two separate steps.
\* Between them the tickets are "on their way" and NoneMissing breaks.
EXTENDS Integers

(*--algorithm tickets
variables
  free = 4,
  sent = 0,
  wanted \in 1..5;
begin
  Reserve:
    if wanted <= free then
      free := free - wanted;
      Send:                        \* NEW: a second label = a second step
        sent := sent + wanted;
    end if;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Never promise more tickets than there are.
NotOversold == free >= 0

NoneMissing == free + sent = 4     \* too strict now!
====
