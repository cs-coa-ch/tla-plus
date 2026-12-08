---- MODULE Counter3_Workers ----
\* Lecture 05 -- N identical workers: a process SET, `self`,
\* and a process-local variable `seen`.
EXTENDS Integers

CONSTANT N            \* number of workers

(*--algorithm counter_workers
variables
  counter = 0;

process worker \in 1..N
variables
  seen = 0;           \* every worker has its OWN copy
begin
  Read:
    seen := counter;
  Write:
    counter := seen + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AllDone == \A w \in 1..N : pc[w] = "Done"
Correct == AllDone => counter = N
====
