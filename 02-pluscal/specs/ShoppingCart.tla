---- MODULE ShoppingCart ----
\* Lecture 02 -- a sequence of structures: change one price, then add up
\* the prices in a cart.
EXTENDS Integers, Sequences, TLC

(*--algorithm shopping_cart
variables
  cart = << [name |-> "apple", price |-> 2],
            [name |-> "bread", price |-> 3],
            [name |-> "milk",  price |-> 1] >>,
  total = 0,
  i = 1;
begin
  Discount:
    cart[3].price := 0;      \* milk is free today: change ONE field of ONE element
  Sum:
    while i <= Len(cart) do
      total := total + cart[i].price;
      i := i + 1;
    end while;
  Check:
    assert total = 5;    \* 2 + 3 + 0
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
