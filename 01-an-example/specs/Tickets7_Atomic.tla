---- MODULE Tickets7_Atomic ----
\* Lecture 01, step 7 -- the fix: looking and reserving happen in
\* ONE step (one label), so no other customer can sneak in between.
EXTENDS Integers

(*--algorithm tickets
variables
  free = 4,
  sent = 0;

process Customer \in 1..2
  variables wanted \in 1..4;
begin
  Reserve:                         \* look + reserve: one atomic step
    if wanted <= free then
      free := free - wanted;
      Send:
        sent := sent + wanted;
    end if;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Never promise more tickets than there are.
NotOversold == free >= 0

NoneInvented == free + sent <= 4
====
