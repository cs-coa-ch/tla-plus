---- MODULE LinkedLists ----
\* Lecture 08 -- a reusable module: linked lists over any set of nodes.
\* Use it with:   INSTANCE LinkedLists WITH NULL <- NULL
\* (it has no .cfg: it is not a model, just a library)
LOCAL INSTANCE Integers     \* LOCAL: only for use inside this module,
LOCAL INSTANCE FiniteSets   \* not passed on to whoever imports us

CONSTANT NULL

\* all pointer structures over the set of nodes N
PointerStructures(N) ==
  {[head |-> h, next |-> f] : h \in N \union {NULL},
                              f \in [N -> N \union {NULL}]}

\* the nodes of a list are the domain of its next-function
NodesOf(l) == DOMAIN l.next

RECURSIVE Step(_, _)
Step(l, k) ==
  IF k = 0 THEN l.head
  ELSE LET prev == Step(l, k - 1)
       IN  IF prev = NULL THEN NULL ELSE l.next[prev]

InList(l) == {Step(l, k) : k \in 0..Cardinality(NodesOf(l))} \ {NULL}

IsLinkedList(l) == \A x \in NodesOf(l) \ InList(l) : l.next[x] = NULL

LinkedLists(N) == {l \in PointerStructures(N) : IsLinkedList(l)}

HasCycle(l) ==
  \E i, j \in 0..Cardinality(NodesOf(l)) :
     i < j /\ Step(l, i) # NULL /\ Step(l, i) = Step(l, j)
====
