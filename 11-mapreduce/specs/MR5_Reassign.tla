---- MODULE MR5_Reassign ----
\* Lecture 11, step 5 -- recovery: the reducer reassigns the work of crashed
\* workers to workers that are still alive.
\* To make that possible the design changes a little:
\*   - the input is cut into chunks 1..NumWorkers (chunk c starts at worker c);
\*   - todo[w] is the set of chunks worker w still has to do (it can grow!);
\*   - results are messages [chunk |-> c, sum |-> s] in the reducer's inbox.
EXTENDS Integers, Sequences, FiniteSets

CONSTANTS Size, MaxValue, NumWorkers, MaxCrashes
ASSUME NumWorkers \in 1..Size
ASSUME MaxCrashes \in 0..(NumWorkers - 1)   \* at least one worker survives

Reducer  == 0
Workers  == 1..NumWorkers
Chunks   == 1..NumWorkers
NoResult == -1
PossibleInputs == [1..Size -> 0..MaxValue]

\* The positions of the input that belong to chunk c (round robin).
Chunk(c) == {i \in 1..Size : ((i - 1) % NumWorkers) + 1 = c}

RECURSIVE SumSeq(_)
SumSeq(s) == IF Len(s) = 0 THEN 0 ELSE Head(s) + SumSeq(Tail(s))

RECURSIVE SumAt(_, _)
SumAt(s, idx) == IF idx = {} THEN 0
                 ELSE LET i == CHOOSE j \in idx : TRUE
                      IN  s[i] + SumAt(s, idx \ {i})

(*--algorithm mapreduce
variables
  input \in PossibleInputs,
  todo = [w \in Workers |-> {}],    \* chunks that worker w still has to do
  inbox = <<>>,                     \* result messages sent to the reducer
  crashed = {},
  final = NoResult;

define
  Correct  == final /= NoResult => final = SumSeq(input)
  Finishes == <>(final /= NoResult)
end define;

fair process reducer = Reducer
variables total = 0, pending = Chunks;   \* chunks without a result yet
begin
  Assign:
    todo := [w \in Workers |-> {w}];
  Collect:
    while pending /= {} do
      either
        \* (a) a result has arrived: add it up
        await inbox /= <<>>;
        total := total + Head(inbox).sum;
        pending := pending \ {Head(inbox).chunk};
        inbox := Tail(inbox);
      or
        \* (b) a worker has crashed: move its chunks to a live worker
        with dead \in crashed, alive \in Workers \ crashed do
          await todo[dead] /= {};
          todo := [todo EXCEPT ![alive] = @ \union todo[dead],
                               ![dead]  = {}];
        end with;
      end either;
    end while;
  Finish:
    final := total;
end process;

fair process worker \in Workers
begin
  Work:
    while self \notin crashed /\ final = NoResult do
      with c \in todo[self] do
        either
          \* do one chunk and send the result
          inbox := Append(inbox, [chunk |-> c, sum |-> SumAt(input, Chunk(c))]);
          todo[self] := todo[self] \ {c};
        or
          \* ... or crash in the middle of it
          await Cardinality(crashed) < MaxCrashes;
          crashed := crashed \union {self};
        end either;
      end with;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
