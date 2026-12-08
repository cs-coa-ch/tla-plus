---- MODULE Stack1_Client ----
\* Lecture 08 -- a stack = a set of valid values + operations.
\* A small client pushes a whole sequence, then pops everything.
\* LIFO: things come out in reverse order.
EXTENDS Integers, Sequences, TLC

CONSTANTS Values, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

\* ---- the data structure ------------------------------------------
\* valid values: all sequences (the top of the stack is at the front)
Stacks == SeqsUpTo(Values, N)
\* operations
Push(st, x) == <<x>> \o st
Top(st)     == Head(st)          \* only for non-empty stacks
Pop(st)     == Tail(st)          \* only for non-empty stacks
\* -------------------------------------------------------------------

Reverse(s) == [i \in 1..Len(s) |-> s[Len(s) - i + 1]]

(*--algorithm stack_client
variables
  input \in SeqsUpTo(Values, N),
  st = <<>>,
  output = <<>>,
  i = 1;
begin
  PushAll:
    while i <= Len(input) do
      st := Push(st, input[i]);
      i := i + 1;
    end while;
  PopAll:
    while st # <<>> do
      output := Append(output, Top(st));
      st := Pop(st);
    end while;
  Check:
    assert output = Reverse(input);       \* LIFO
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == st \in Stacks
====
