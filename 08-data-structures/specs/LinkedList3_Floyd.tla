---- MODULE LinkedList3_Floyd ----
\* Lecture 08 -- Floyd's "tortoise and hare" cycle detection,
\* checked against HasCycle for ALL linked lists over Nodes.
EXTENDS Integers, FiniteSets, TLC

CONSTANTS Nodes, NULL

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

(*--algorithm floyd
variables
  list \in LinkedLists,
  tortoise = list.head,
  hare = list.head,
  done = FALSE,
  cycle = FALSE;
begin
  Run:
    while ~done do
      if hare = NULL \/ list.next[hare] = NULL then
        done := TRUE;                       \* the hare fell off the end
      else
        tortoise := list.next[tortoise];    \* one step
        hare := list.next[list.next[hare]]; \* two steps
        if tortoise = hare then
          cycle := TRUE;                    \* the hare caught up
          done := TRUE;
        end if;
      end if;
    end while;
  Check:
    assert cycle = HasCycle(list);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
