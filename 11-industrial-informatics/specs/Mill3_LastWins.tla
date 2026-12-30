---- MODULE Mill3_LastWins ----
\* Lecture 11 -- no mix any more, but a client can overwrite settings
\* which it has never seen. "blind" is only there for the check.
EXTENDS Integers

Old  == [speed |-> 8000, feed |->  800]
Want == [planner  |-> [speed |-> 8000, feed |-> 1200],
         operator |-> [speed |-> 4000, feed |->  400]]
Clients == {"planner", "operator"}

(*--algorithm mill
variables stored = Old, version = 1, blind = FALSE;

process client \in Clients
variables seen = 0;
begin
  Get:
    seen := version;
  Put:
    blind   := blind \/ version # seen;    \* only for the check
    stored  := Want[self];
    version := version + 1;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoMix == stored \in {Old, Want["planner"], Want["operator"]}
NobodyIsBlind == ~blind
====
