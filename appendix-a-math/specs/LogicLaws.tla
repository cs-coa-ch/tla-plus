---- MODULE LogicLaws ----
\* Appendix A -- let TLC check the laws of logic for ALL cases.
\* BOOLEAN = {TRUE, FALSE}, so "\A a, b \in BOOLEAN" is a whole truth table.
EXTENDS Integers, TLC

DeMorganAnd == \A a, b \in BOOLEAN : ~(a /\ b) <=> (~a \/ ~b)
DeMorganOr  == \A a, b \in BOOLEAN : ~(a \/ b) <=> (~a /\ ~b)
ImpliesAsOr == \A a, b \in BOOLEAN : (a => b) <=> (~a \/ b)
Contrapos   == \A a, b \in BOOLEAN : (a => b) <=> (~b => ~a)
Distribute  == \A a, b, c \in BOOLEAN : (a /\ (b \/ c)) <=> ((a /\ b) \/ (a /\ c))

\* Quantifier negation, for every subset S of 1..3 and EVERY predicate P
\* on 1..3 (a predicate is just a function from 1..3 to BOOLEAN).
NotAll   == \A S \in SUBSET (1..3), P \in [1..3 -> BOOLEAN] :
              (~\A x \in S : P[x]) <=> (\E x \in S : ~P[x])
NotExist == \A S \in SUBSET (1..3), P \in [1..3 -> BOOLEAN] :
              (~\E x \in S : P[x]) <=> (\A x \in S : ~P[x])

\* The order of nested quantifiers matters:
\* "every x has some y that differs from it"   -- TRUE
\* "some y differs from every x (also itself)" -- FALSE
ForallExists == \A x \in 1..3 : \E y \in 1..3 : x # y
ExistsForall == \E y \in 1..3 : \A x \in 1..3 : x # y

(*--algorithm laws
begin
  Check:
    assert DeMorganAnd;
    assert DeMorganOr;
    assert ImpliesAsOr;
    assert Contrapos;
    assert Distribute;
    assert NotAll;
    assert NotExist;
    assert ForallExists = TRUE;
    assert ExistsForall = FALSE;
    assert (\A x \in {} : FALSE) = TRUE;     \* vacuous truth
    assert (\E x \in {} : TRUE) = FALSE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
