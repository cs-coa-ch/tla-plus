---- MODULE LinkedList4_Module ----
\* Lecture 08 -- Floyd's algorithm again, but the linked-list
\* definitions now come from our own module LinkedLists.tla.
EXTENDS Integers, TLC

CONSTANTS Nodes, NULL

INSTANCE LinkedLists WITH NULL <- NULL

(*--algorithm floyd
variables
  list \in LinkedLists(Nodes),
  tortoise = list.head,
  hare = list.head,
  done = FALSE,
  cycle = FALSE;
begin
  Run:
    while ~done do
      if hare = NULL \/ list.next[hare] = NULL then
        done := TRUE;
      else
        tortoise := list.next[tortoise];
        hare := list.next[list.next[hare]];
        if tortoise = hare then
          cycle := TRUE;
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
