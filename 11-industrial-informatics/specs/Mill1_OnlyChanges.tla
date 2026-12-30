---- MODULE Mill1_OnlyChanges ----
\* Lecture 11 -- the server writes only the numbers which have changed.
\* TLC finds a mix: the speed of the operator, the feed of the planner.
EXTENDS Integers

Old  == [speed |-> 8000, feed |->  800]
Want == [planner  |-> [speed |-> 8000, feed |-> 1200],
         operator |-> [speed |-> 4000, feed |->  400]]
Clients == {"planner", "operator"}

(*--algorithm mill
variables stored = Old;

process client \in Clients
variables seen = Old;
begin
  Read:
    seen := stored;
  Write:
    stored := [p \in {"speed", "feed"} |->
                 IF Want[self][p] # seen[p] THEN Want[self][p]
                                            ELSE stored[p]];
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoMix == stored \in {Old, Want["planner"], Want["operator"]}
====
