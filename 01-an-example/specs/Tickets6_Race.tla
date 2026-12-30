---- MODULE Tickets6_Race ----
\* Lecture 01, step 6 -- two customers order at the same time.
\* Each order alone can be served, but looking and reserving are
\* separate steps: a classic check-then-act race condition.
EXTENDS Integers

(*--algorithm tickets
variables
  free = 4,
  sent = 0;

process Customer \in 1..2          \* NEW: two copies of this process
  variables wanted \in 1..4;       \* each copy has its own order
begin
  Look:
    if wanted <= free then
      Reserve:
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
