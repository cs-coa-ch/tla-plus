---- MODULE Counter2_Atomic ----
\* Lecture 05 -- the same story, but read + write happen in ONE label,
\* i.e. in one atomic step. Nobody can sneak in between.
EXTENDS Integers

(*--algorithm counter_atomic
variables
  counter = 0;

process Alice = "alice"
begin
  IncA:
    counter := counter + 1;
end process;

process Bob = "bob"
begin
  IncB:
    counter := counter + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

BothDone == pc["alice"] = "Done" /\ pc["bob"] = "Done"
Correct  == BothDone => counter = 2
====
