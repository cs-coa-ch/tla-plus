---- MODULE Lock2_Atomic ----
\* Lecture 05 -- the same lock, but check-and-take is ONE atomic step
\* (like a hardware test-and-set or compare-and-swap instruction).
EXTENDS Integers

(*--algorithm lock_atomic
variables
  locked = FALSE;

process p \in {1, 2}
begin
  Acquire:
    await ~locked;
    locked := TRUE;         \* same label: nobody can sneak in between
  CS:
    skip;
  Release:
    locked := FALSE;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

MutualExclusion == ~(pc[1] = "CS" /\ pc[2] = "CS")
====
