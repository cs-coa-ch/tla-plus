---- MODULE CounterWith ----
\* Lecture 05 -- `with` inside a process: choosing a value and using it
\* is ONE atomic step. TLC tries every choice.
EXTENDS Integers

(*--algorithm counter_with
variables
  counter = 0;

process worker \in 1..2
begin
  Add:
    with amount \in 1..2 do
      counter := counter + amount;
    end with;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

InRange == counter \in 0..4
====
