---- MODULE Queue1_Printer ----
\* Lecture 08 -- a queue: the printer prints jobs in the order they arrived.
\* Same client shape as for the stack, but now FIFO.
EXTENDS Integers, Sequences, TLC

CONSTANTS Jobs, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

\* ---- the data structure ------------------------------------------
Queues == SeqsUpTo(Jobs, N)
Enqueue(q, x) == Append(q, x)    \* new jobs go to the back
Front(q)      == Head(q)         \* only for non-empty queues
Dequeue(q)    == Tail(q)         \* only for non-empty queues
\* -------------------------------------------------------------------

(*--algorithm printer
variables
  jobs \in SeqsUpTo(Jobs, N),
  q = <<>>,
  printed = <<>>,
  i = 1;
begin
  SubmitAll:
    while i <= Len(jobs) do
      q := Enqueue(q, jobs[i]);
      i := i + 1;
    end while;
  PrintAll:
    while q # <<>> do
      printed := Append(printed, Front(q));
      q := Dequeue(q);
    end while;
  Check:
    assert printed = jobs;               \* FIFO
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == q \in Queues
====
