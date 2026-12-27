---- MODULE MR4_Crash ----
\* Lecture 11, step 4 -- workers can crash.
\* Instead of doing its work, a worker may crash (at most MaxCrashes of them).
\* The reducer still waits for every result slot: it hangs, Finishes fails.
EXTENDS Integers, Sequences, FiniteSets   \* FiniteSets: Cardinality

CONSTANTS Size, MaxValue, NumWorkers, MaxCrashes
ASSUME NumWorkers \in 1..Size          \* every worker gets at least one item
ASSUME MaxCrashes \in 0..NumWorkers

Reducer  == 0                          \* process id of the reducer
Workers  == 1..NumWorkers              \* process ids of the workers
NoResult == -1                         \* "nothing here yet"
PossibleInputs == [1..Size -> 0..MaxValue]

\* The positions of the input that worker w sums (round robin):
\* Size = 3, NumWorkers = 2  ==>  Chunk(1) = {1, 3},  Chunk(2) = {2}
Chunk(w) == {i \in 1..Size : ((i - 1) % NumWorkers) + 1 = w}

RECURSIVE SumSeq(_)
SumSeq(s) == IF Len(s) = 0 THEN 0 ELSE Head(s) + SumSeq(Tail(s))

\* Sum of s[i] for all positions i in the set idx.
RECURSIVE SumAt(_, _)
SumAt(s, idx) == IF idx = {} THEN 0
                 ELSE LET i == CHOOSE j \in idx : TRUE
                      IN  s[i] + SumAt(s, idx \ {i})

(*--algorithm mapreduce
variables
  input \in PossibleInputs,
  assigned = [w \in Workers |-> {}],        \* chunk given to each worker
  result = [w \in Workers |-> NoResult],    \* one result slot per worker
  final = NoResult,                         \* the reducer's answer
  crashed = {};                             \* workers that have crashed

define
  \* Safety: once there is an answer, it is the right one.
  Correct == final /= NoResult => final = SumSeq(input)
  \* Liveness: the reducer eventually produces an answer.
  Finishes == <>(final /= NoResult)
end define;

fair process reducer = Reducer
variables total = 0, pending = Workers;
begin
  Assign:
    assigned := [w \in Workers |-> Chunk(w)];
  Collect:
    while pending /= {} do
      with w \in pending do
        await result[w] /= NoResult;
        total := total + result[w];
        pending := pending \ {w};
      end with;
    end while;
  Finish:
    final := total;
end process;

fair process worker \in Workers
begin
  Work:
    await assigned[self] /= {};
    either
      result[self] := SumAt(input, assigned[self]);   \* do the work
    or
      await Cardinality(crashed) < MaxCrashes;        \* ... or crash
      crashed := crashed \union {self};
    end either;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
