---- MODULE EvalStructures ----
\* Lecture 02 -- "evaluate this expression": structures (records).
\* Every assert below is TRUE, so TLC reports no error.
EXTENDS Integers, Sequences, TLC

(*--algorithm eval_structures
variables
  apple = [name |-> "apple", price |-> 2],
  cart = << [name |-> "apple", price |-> 2],
            [name |-> "bread", price |-> 3] >>;
begin
  Eval:
    assert apple.name = "apple";
    assert apple.price = 2;
    assert apple = [price |-> 2, name |-> "apple"];   \* field order does not matter
    assert apple /= [name |-> "apple", price |-> 3];
    assert cart[2].name = "bread";                    \* 2nd element, field name
    assert cart[1].price + cart[2].price = 5;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
