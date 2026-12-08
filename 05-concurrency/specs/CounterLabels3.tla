---- MODULE CounterLabels3 ----
\* Lecture 05 -- the same three statements, cut into 3 label(s).
\* THREE labels: even more places where others can sneak in.
EXTENDS Integers

(*--algorithm counter_labels3
variables
  counter = 0;

process worker \in 1..2
variables
  seen = 0,
  plusOne = 0;
begin
  Read:
    seen := counter;
  Add:
    plusOne := seen + 1;
  Write:
    counter := plusOne;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AllDone == \A w \in 1..2 : pc[w] = "Done"
Correct == AllDone => counter = 2
====
