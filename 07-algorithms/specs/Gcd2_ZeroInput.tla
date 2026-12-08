---- MODULE Gcd2_ZeroInput ----
\* Lecture 07 -- what if somebody calls Euclid with 0?
\* We only check termination here (no assert).
EXTENDS Integers, TLC

CONSTANT N

(*--fair algorithm euclid
variables
  x \in 0..N,          \* 0 is now allowed
  y \in 0..N,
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
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

Terminates == <>(pc = "Done")
====
