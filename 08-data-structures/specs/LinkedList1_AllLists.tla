---- MODULE LinkedList1_AllLists ----
\* Lecture 08 -- ALL linked lists over a few nodes, as one set.
\* We use TLC as an example generator: is our belief about cycles true?
EXTENDS Integers, FiniteSets, TLC

CONSTANTS Nodes, NULL

\* a list: where it starts, and where each node's "next" pointer goes
PointerStructures ==
  {[head |-> h, next |-> f] : h \in Nodes \union {NULL},
                              f \in [Nodes -> Nodes \union {NULL}]}

\* the node we reach after following "next" k times from the head
RECURSIVE Step(_, _)
Step(l, k) ==
  IF k = 0 THEN l.head
  ELSE LET prev == Step(l, k - 1)
       IN  IF prev = NULL THEN NULL ELSE l.next[prev]

\* the nodes that belong to the list
InList(l) == {Step(l, k) : k \in 0..Cardinality(Nodes)} \ {NULL}

\* validity predicate: nodes that are not in the list point to NULL
IsLinkedList(l) == \A x \in Nodes \ InList(l) : l.next[x] = NULL

LinkedLists == {l \in PointerStructures : IsLinkedList(l)}

\* WHAT: walking from the head, we visit some node twice
HasCycle(l) ==
  \E i, j \in 0..Cardinality(Nodes) :
     i < j /\ Step(l, i) # NULL /\ Step(l, i) = Step(l, j)

(*--algorithm look
variables
  list \in LinkedLists;
begin
  Look:
    skip;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* our (wrong) belief: "if there is a cycle, we come back to the head"
HeadOnCycle ==
  HasCycle(list) => \E k \in 1..Cardinality(Nodes) : Step(list, k) = list.head
====
