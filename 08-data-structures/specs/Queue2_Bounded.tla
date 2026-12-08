---- MODULE Queue2_Bounded ----
\* Lecture 08 -- a BOUNDED queue (at most Capacity jobs waiting).
\* Submitting and printing now interleave in every possible order.
EXTENDS Integers, Sequences, TLC

CONSTANTS Jobs, Capacity, N   \* N = how many jobs are submitted in total

ASSUME Capacity >= 1

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

\* ---- the data structure ------------------------------------------
\* valid values: sequences that are not longer than the capacity
BoundedQueues == SeqsUpTo(Jobs, Capacity)
Enqueue(q, x) == Append(q, x)
Front(q)      == Head(q)
Dequeue(q)    == Tail(q)
\* -------------------------------------------------------------------

(*--algorithm printer
variables
  q = <<>>,
  sent = <<>>,      \* everything ever submitted, in order
  printed = <<>>;   \* everything ever printed, in order
begin
  Run:
    while Len(printed) < N do
      either
        \* a user submits a job
        await Len(sent) < N /\ Len(q) < Capacity;
        with j \in Jobs do
          q := Enqueue(q, j);
          sent := Append(sent, j);
        end with;
      or
        \* the printer prints the front job
        await q # <<>>;
        printed := Append(printed, Front(q));
        q := Dequeue(q);
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* q is always a valid bounded queue
TypeOK == q \in BoundedQueues

\* FIFO: what was printed, followed by what is waiting, is exactly
\* what was submitted
FIFO == printed \o q = sent
====
