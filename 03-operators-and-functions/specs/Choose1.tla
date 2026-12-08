---- MODULE Choose1 ----
\* Lecture 03 -- CHOOSE x \in S : P(x)  =  "the (some) x in S with P(x)".
EXTENDS Integers, TLC

Max(S) == CHOOSE x \in S : \A y \in S : y <= x
Min(S) == CHOOSE x \in S : \A y \in S : x <= y

Offers == { [shop |-> "A", price |-> 20],
            [shop |-> "B", price |-> 15],
            [shop |-> "C", price |-> 18] }

Cheapest == CHOOSE o \in Offers : \A p \in Offers : o.price <= p.price

(*--algorithm playground
begin
  Check:
    assert (CHOOSE x \in 1..10 : x * x = 49) = 7;
    assert Max({3, 1, 4}) = 4;
    assert Min({3, 1, 4}) = 1;
    assert Cheapest.shop = "B";
    \* Several candidates: we only know it is ONE of them ...
    assert (CHOOSE x \in {1, 2, 3} : x > 1) \in {2, 3};
    \* ... but it is always the SAME one (CHOOSE is not random).
    assert (CHOOSE x \in {1, 2, 3} : x > 1) = (CHOOSE x \in {1, 2, 3} : x > 1);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
