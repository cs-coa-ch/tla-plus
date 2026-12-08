---- MODULE Inventory1 ----
\* Lecture 03 -- a function as a variable. `stock[item] := ...` in PlusCal
\* is translated to  stock' = [stock EXCEPT ![item] = ...].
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
      with item \in Items do            \* a customer wants some item
        if stock[item] > 0 then
          stock[item] := stock[item] - 1;
        end if;
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
