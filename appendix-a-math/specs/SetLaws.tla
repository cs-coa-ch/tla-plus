---- MODULE SetLaws ----
\* Appendix A -- set laws, checked for all subsets of a small universe.
EXTENDS Integers, FiniteSets, TLC

U == 1..3                     \* the "universe"
Sets == SUBSET U              \* all 8 subsets of U

DeMorganSets ==
  \A A, B \in Sets : U \ (A \union B) = (U \ A) \intersect (U \ B)
DistributeSets ==
  \A A, B, C \in Sets : A \intersect (B \union C) = (A \intersect B) \union (A \intersect C)
SubsetMeans ==
  \A A, B \in Sets : (A \subseteq B) <=> (\A x \in A : x \in B)
PowerSetSize ==
  \A A \in Sets : Cardinality(SUBSET A) = 2 ^ Cardinality(A)

\* A relation is a set of pairs. "ann likes ben", ...
Likes == {<<"ann", "ben">>, <<"ben", "ann">>, <<"ben", "cem">>}
IsSymmetric(R) == \A <<x, y>> \in R : <<y, x>> \in R

(*--algorithm laws
begin
  Check:
    assert DeMorganSets;
    assert DistributeSets;
    assert SubsetMeans;
    assert PowerSetSize;
    assert <<"ann", "ben">> \in Likes;
    assert IsSymmetric(Likes) = FALSE;        \* ben likes cem, not back
    assert IsSymmetric(Likes \ {<<"ben", "cem">>}) = TRUE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
