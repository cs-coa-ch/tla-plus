---- MODULE Inventory2_Bug ----
\* Lecture 03 -- same shop with a wrong stock check.
EXTENDS Integers

(*--algorithm shop
variables stock = [apple |-> 2, bread |-> 1];
define
  Items         == DOMAIN stock
  SomethingLeft == \E i \in Items : stock[i] > 0
  NeverNegative == \A i \in Items : stock[i] >= 0
end define;
begin
  Sell:
    while SomethingLeft do
      with item \in Items do
        if stock[item] >= 0 then        \* BUG: should be  > 0
          stock[item] := stock[item] - 1;
        end if;
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
