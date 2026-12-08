---- MODULE WrongLaw ----
\* Appendix A -- a popular mistake: "not (a and b)" is NOT "not a and not b".
\* a and b are variables, so TLC shows the values that break the law.
EXTENDS TLC

(*--algorithm wrong
variables
  a \in BOOLEAN,
  b \in BOOLEAN;
begin
  Check:
    assert ~(a /\ b) <=> (~a /\ ~b);     \* WRONG on purpose
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
