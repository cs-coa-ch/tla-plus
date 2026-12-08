---- MODULE BST2_Search ----
\* Lecture 08 -- searching a BST, checked against "is the key in the
\* tree?" for ALL small BSTs and ALL keys.
EXTENDS Integers, TLC

CONSTANTS Keys, NULL, Depth

\* all binary trees of height <= d: either empty (NULL) or a node
RECURSIVE Trees(_)
Trees(d) ==
  IF d = 0 THEN {NULL}
  ELSE {NULL} \union
       {[key |-> k, left |-> l, right |-> r] : k \in Keys,
                                                l \in Trees(d - 1),
                                                r \in Trees(d - 1)}

\* all keys stored in tree t
RECURSIVE KeysOf(_)
KeysOf(t) ==
  IF t = NULL THEN {}
  ELSE {t.key} \union KeysOf(t.left) \union KeysOf(t.right)

\* validity predicate: the binary search tree property
RECURSIVE IsBST(_)
IsBST(t) ==
  \/ t = NULL
  \/ /\ \A k \in KeysOf(t.left)  : k < t.key   \* everything left is smaller
     /\ \A k \in KeysOf(t.right) : k > t.key   \* everything right is larger
     /\ IsBST(t.left)
     /\ IsBST(t.right)

(*--algorithm search
variables
  tree \in {t \in Trees(Depth) : IsBST(t)},   \* precondition
  target \in Keys,
  node = tree,
  found = FALSE;
begin
  Search:
    while node # NULL /\ ~found do
      if target = node.key then
        found := TRUE;
      elsif target < node.key then
        node := node.left;
      else
        node := node.right;
      end if;
    end while;
  Check:
    assert found = (target \in KeysOf(tree));
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
