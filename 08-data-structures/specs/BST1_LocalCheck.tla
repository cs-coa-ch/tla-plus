---- MODULE BST1_LocalCheck ----
\* Lecture 08 -- the binary search tree (BST) property.
\* A tempting shortcut only compares each node with its children.
\* Is that the same thing? TLC compares both for ALL small trees.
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

\* the shortcut: only look at the direct children
RECURSIVE IsBSTLocal(_)
IsBSTLocal(t) ==
  \/ t = NULL
  \/ /\ t.left  = NULL \/ t.left.key  < t.key
     /\ t.right = NULL \/ t.right.key > t.key
     /\ IsBSTLocal(t.left)
     /\ IsBSTLocal(t.right)

(*--algorithm look
variables
  tree \in Trees(Depth);
begin
  Look:
    skip;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

ShortcutIsEnough == IsBSTLocal(tree) => IsBST(tree)
====
