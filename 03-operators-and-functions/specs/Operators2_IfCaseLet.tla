---- MODULE Operators2_IfCaseLet ----
\* Lecture 03 -- IF/THEN/ELSE, CASE and LET/IN are expressions:
\* they always produce a value.
EXTENDS Integers, TLC

Max2(a, b) == IF a >= b THEN a ELSE b
Abs(x)     == IF x < 0 THEN -x ELSE x

\* Swiss school grades 1..6 (integers only here)
GradeText(g) ==
  CASE g < 4  -> "fail"
    [] g = 4  -> "pass"
    [] g = 5  -> "good"
    [] g = 6  -> "excellent"

Postage(zone) ==
  CASE zone = "CH" -> 2
    [] zone = "EU" -> 5
    [] OTHER       -> 9           \* every other zone

\* LET gives names to intermediate results (like local variables)
ShippingCost(kg, express) ==
  LET base  == IF kg <= 2 THEN 7 ELSE 12
      extra == IF express THEN 10 ELSE 0
  IN  base + extra

(*--algorithm playground
begin
  Check:
    assert Max2(3, 8) = 8;
    assert Abs(-5) = 5;
    assert GradeText(3) = "fail";
    assert GradeText(6) = "excellent";
    assert Postage("EU") = 5;
    assert Postage("JP") = 9;
    assert ShippingCost(1, FALSE) = 7;
    assert ShippingCost(5, TRUE) = 22;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
