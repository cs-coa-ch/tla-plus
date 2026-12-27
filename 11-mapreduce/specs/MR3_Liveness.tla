---- MODULE MR3_Liveness ----
\* Lecture 11, step 3a -- does the reducer ever finish? (No fairness yet.)
\* Same algorithm as MR2_Workers, plus a liveness property: Finishes.
\* Without fairness TLC may let every process stop forever ("stutter"),
\* so Finishes is violated.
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
  \* Liveness: the reducer eventually produces an answer.
  Finishes == <>(final /= NoResult)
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
