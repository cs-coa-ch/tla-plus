---- MODULE Procedure1_Add ----
\* Lecture 05 -- a procedure with a parameter and a local variable.
\* Each worker calls Add twice. The procedure protects the
\* read/write with a lock, so no update is lost.
EXTENDS Integers, Sequences    \* procedures need Sequences (call stack)

(*--algorithm procedure_add
variables
  counter = 0,
  locked = FALSE;

procedure Add(amount)
variables seen = 0;
begin
  Acquire:
    await ~locked;
    locked := TRUE;
  Read:
    seen := counter;
  Write:
    counter := seen + amount;
  Release:
    locked := FALSE;
    return;
end procedure;

process worker \in 1..2
begin
  First:
    call Add(1);
  Second:                \* a label is required after a call
    call Add(2);
  Finish:
    skip;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AllDone == \A w \in 1..2 : pc[w] = "Done"
Correct == AllDone => counter = 6
====
