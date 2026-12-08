---- MODULE CounterLabels1 ----
\* Lecture 05 -- the same three statements, cut into 1 label(s).
\* ONE label: read, add and write are one atomic step.
EXTENDS Integers

(*--algorithm counter_labels1
variables
  counter = 0;

process worker \in 1..2
variables
  seen = 0,
  plusOne = 0;
begin
  Inc:
    seen := counter;
    plusOne := seen + 1;
    counter := plusOne;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AllDone == \A w \in 1..2 : pc[w] = "Done"
Correct == AllDone => counter = 2
====
