---- MODULE MR2_Workers ----
\* Lecture 11, step 2 -- split the work.
\* A reducer gives every worker a chunk of the input. Each worker sums its
\* chunk and writes the result into its own result slot. The reducer adds
\* up the slots. Safety: if the reducer has finished, its answer is right.
EXTENDS Integers, Sequences

CONSTANTS Size, MaxValue, NumWorkers
ASSUME NumWorkers \in 1..Size          \* every worker gets at least one item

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
  final = NoResult;                         \* the reducer's answer

define
  \* Safety: once there is an answer, it is the right one.
  Correct == final /= NoResult => final = SumSeq(input)
end define;

process reducer = Reducer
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

process worker \in Workers
begin
  Work:
    await assigned[self] /= {};
    result[self] := SumAt(input, assigned[self]);
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
