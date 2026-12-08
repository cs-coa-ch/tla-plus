---- MODULE ShoppingBudget ----
\* Lecture 02 -- nondeterminism with `with`.
\* A shopper puts two items into the cart, picking any item each time.
\* The budget is 5 CHF. Only cheese + cheese is too expensive.
EXTENDS Integers, Sequences

(*--algorithm shopping_budget
variables
  cart = <<>>,
  total = 0;
begin
  Shop:
    while Len(cart) < 2 do
      with item \in { [name |-> "apple",  price |-> 1],
                      [name |-> "bread",  price |-> 2],
                      [name |-> "cheese", price |-> 3] } do
        cart := Append(cart, item.name);
        total := total + item.price;
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

WithinBudget == total <= 5
====
