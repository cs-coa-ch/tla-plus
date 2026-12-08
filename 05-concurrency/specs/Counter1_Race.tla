---- MODULE Counter1_Race ----
\* Lecture 05 -- Alice and Bob both increment a shared counter.
\* Reading and writing are two separate steps (two labels): lost update!
EXTENDS Integers

(*--algorithm counter_race
variables
  counter = 0,
  aliceSaw = 0,     \* what Alice read
  bobSaw = 0;       \* what Bob read

process Alice = "alice"
begin
  ReadA:
    aliceSaw := counter;
  WriteA:
    counter := aliceSaw + 1;
end process;

process Bob = "bob"
begin
  ReadB:
    bobSaw := counter;
  WriteB:
    counter := bobSaw + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* When both are finished, the counter must be 2.
BothDone == pc["alice"] = "Done" /\ pc["bob"] = "Done"
Correct  == BothDone => counter = 2
====
