---- MODULE Operators1_Basics ----
\* Lecture 03 -- an operator is a named expression.
\* The algorithm is only a "playground": one step that checks each
\* assert once. If all asserts hold, TLC reports "no error".
EXTENDS Integers, TLC

Double(x)        == 2 * x
Square(x)        == x * x
Area(w, h)       == w * h
IsEven(n)        == n % 2 = 0          \* % = remainder
Half(n)          == n \div 2           \* integer division, rounds down
Workdays         == 1..5               \* no arguments: a named value
SquareArea(side) == Area(side, side)   \* operators can use operators

(*--algorithm playground
begin
  Check:
    assert Double(21) = 42;
    assert Square(7) = 49;
    assert Area(3, 4) = 12;
    assert IsEven(10) = TRUE;
    assert IsEven(7) = FALSE;
    assert Half(7) = 3;
    assert Workdays = {1, 2, 3, 4, 5};
    assert SquareArea(5) = 25;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
