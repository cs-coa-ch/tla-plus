---- MODULE Peterson1 ----
\* Lecture 05 -- Peterson's algorithm: mutual exclusion with ordinary reads and writes only.
\* Every label reads or writes at most one shared variable.
EXTENDS Integers

(*--algorithm peterson
variables
  flag = [q \in {1, 2} |-> FALSE],  \* flag[q]: process q wants to enter
  turn = 1;                         \* who has to give way

define
  Other(q) == 3 - q                 \* the other process: 1 <-> 2
end define;

process proc \in {1, 2}
begin
  SetFlag:
    flag[self] := TRUE;           \* "I want to enter"
  SetTurn:
    turn := Other(self);          \* "... but you go first"
  Wait:
    await flag[Other(self)] = FALSE \/ turn = self;
  CS:
    skip;
  Exit:
    flag[self] := FALSE;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

MutualExclusion == ~(pc[1] = "CS" /\ pc[2] = "CS")
====
