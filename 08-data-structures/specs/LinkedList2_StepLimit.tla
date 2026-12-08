---- MODULE LinkedList2_StepLimit ----
\* Lecture 08 -- a naive cycle detector: "if we can walk MaxSteps steps
\* without falling off the end, there must be a cycle".
EXTENDS Integers, FiniteSets, TLC

CONSTANTS Nodes, NULL, MaxSteps

PointerStructures ==
  {[head |-> h, next |-> f] : h \in Nodes \union {NULL},
                              f \in [Nodes -> Nodes \union {NULL}]}

RECURSIVE Step(_, _)
Step(l, k) ==
  IF k = 0 THEN l.head
  ELSE LET prev == Step(l, k - 1)
       IN  IF prev = NULL THEN NULL ELSE l.next[prev]

InList(l) == {Step(l, k) : k \in 0..Cardinality(Nodes)} \ {NULL}
IsLinkedList(l) == \A x \in Nodes \ InList(l) : l.next[x] = NULL
LinkedLists == {l \in PointerStructures : IsLinkedList(l)}

\* WHAT
HasCycle(l) ==
  \E i, j \in 0..Cardinality(Nodes) :
     i < j /\ Step(l, i) # NULL /\ Step(l, i) = Step(l, j)

(*--algorithm steplimit
variables
  list \in LinkedLists,
  node = list.head,
  steps = 0;
begin
  Walk:
    while node # NULL /\ steps < MaxSteps do
      node := list.next[node];
      steps := steps + 1;
    end while;
  Check:
    assert (node # NULL) = HasCycle(list);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
