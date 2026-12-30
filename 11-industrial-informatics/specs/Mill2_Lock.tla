---- MODULE Mill2_Lock ----
\* Lecture 11 -- one request at a time: the server uses a lock.
EXTENDS Integers

Old  == [speed |-> 8000, feed |->  800]
Want == [planner  |-> [speed |-> 8000, feed |-> 1200],
         operator |-> [speed |-> 4000, feed |->  400]]
Clients == {"planner", "operator"}

(*--algorithm mill
variables stored = Old, lock = "free";

process client \in Clients
variables seen = Old;
begin
  Lock:
    await lock = "free";
    lock := self;
  Read:
    seen := stored;
  Write:
    stored := [p \in {"speed", "feed"} |->
                 IF Want[self][p] # seen[p] THEN Want[self][p]
                                            ELSE stored[p]];
  Unlock:
    lock := "free";
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoMix == stored \in {Old, Want["planner"], Want["operator"]}
====
