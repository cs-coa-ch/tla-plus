---- MODULE Except2_Nested ----
\* Lecture 03 -- EXCEPT for a value INSIDE another value.
EXTENDS Integers, TLC

Shop == [name  |-> "Corner Shop",
         stock |-> [apple |-> 2, bread |-> 1]]

(*--algorithm playground
variables shop = Shop;
begin
  Check:
    assert [Shop EXCEPT !.stock["apple"] = 5]
             = [name |-> "Corner Shop", stock |-> [apple |-> 5, bread |-> 1]];
    \* the long way: a new shop with a new stock
    assert [Shop EXCEPT !.stock["apple"] = 5]
             = [Shop EXCEPT !.stock = [Shop.stock EXCEPT !["apple"] = 5]];
    assert [Shop EXCEPT !.stock["bread"] = @ + 10].stock.bread = 11;
  Deliver:
    shop.stock["bread"] := 7;            \* PlusCal writes the EXCEPT for us
  CheckAgain:
    assert shop = [Shop EXCEPT !.stock["bread"] = 7];
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
