---- MODULE CounterLabels2 ----
\* Lecture 05 -- the same three statements, cut into 2 label(s).
\* TWO labels: another worker can run between Read and AddWrite.
EXTENDS Integers

(*--algorithm counter_labels2
variables
  counter = 0;

process worker \in 1..2
variables
  seen = 0,
  plusOne = 0;
begin
  Read:
    seen := counter;
  AddWrite:
    plusOne := seen + 1;
    counter := plusOne;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AllDone == \A w \in 1..2 : pc[w] = "Done"
Correct == AllDone => counter = 2
====
