---- MODULE Mill4_Version ----
\* Lecture 11 -- the client says which version it has seen. If the settings
\* have changed since then, the server refuses. (In HTTP: If-Match, 412)
EXTENDS Integers

Old  == [speed |-> 8000, feed |->  800]
Want == [planner  |-> [speed |-> 8000, feed |-> 1200],
         operator |-> [speed |-> 4000, feed |->  400]]
Clients == {"planner", "operator"}

(*--algorithm mill
variables stored = Old, version = 1, blind = FALSE,
          answer = [c \in Clients |-> "none"];

process client \in Clients
variables seen = 0;
begin
  Get:
    seen := version;
  Put:
    if version = seen then
      blind   := blind \/ version # seen;  \* only for the check
      stored  := Want[self];
      version := version + 1;
      answer[self] := "ok";
    else
      answer[self] := "look again";
    end if;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoMix == stored \in {Old, Want["planner"], Want["operator"]}
NobodyIsBlind == ~blind
====
