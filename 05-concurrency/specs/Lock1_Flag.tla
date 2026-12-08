---- MODULE Lock1_Flag ----
\* Lecture 05 -- a naive lock: a boolean flag.
\* "Check" and "Take" are two separate steps -> both processes get in.
EXTENDS Integers

(*--algorithm lock_flag
variables
  locked = FALSE;

process p \in {1, 2}
begin
  Check:
    await ~locked;          \* wait until the lock looks free ...
  Take:
    locked := TRUE;         \* ... then take it (too late!)
  CS:
    skip;                   \* the critical section
  Release:
    locked := FALSE;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Never both processes in the critical section at the same time.
MutualExclusion == ~(pc[1] = "CS" /\ pc[2] = "CS")
====
