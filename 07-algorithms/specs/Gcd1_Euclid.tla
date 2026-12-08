---- MODULE Gcd1_Euclid ----
\* Lecture 07 -- Euclid's algorithm (subtraction version).
\* Checked twice: the result is right (assert) AND it always finishes
\* (liveness property, needs a fair algorithm).
EXTENDS Integers, TLC

CONSTANT N

Max(a, b) == IF a > b THEN a ELSE b

\* WHAT
Divides(d, x) == x % d = 0
CommonDivisors(x, y) == {d \in 1..Max(x, y) : Divides(d, x) /\ Divides(d, y)}
Gcd(x, y) == CHOOSE d \in CommonDivisors(x, y) :
               \A e \in CommonDivisors(x, y) : e <= d

(*--fair algorithm euclid
variables
  x \in 1..N,
  y \in 1..N,
  a = x,
  b = y;
begin
  Loop:
    while a # b do
      if a > b then
        a := a - b;
      else
        b := b - a;
      end if;
    end while;
  Check:
    assert a = Gcd(x, y);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* termination: eventually we reach the end
Terminates == <>(pc = "Done")
====
