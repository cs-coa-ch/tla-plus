---- MODULE Shop ----
\* Appendix A -- a demo spec that EXTENDS our Utils module.
\* A customer puts three items (price 1..3 CHF each) into the basket.
\* Promotion: the cheapest item is free.
EXTENDS Integers, Sequences, TLC, Utils

(*--algorithm shop
variables
  basket = <<>>,   \* prices of the items, in scanning order
  total  = 0;      \* what the till displays
begin
  Scan:
    while Len(basket) < 3 do
      with price \in 1..3 do
        basket := Append(basket, price);
        total  := total + price;
      end with;
    end while;
  Promo:   \* "cheapest item for free": remove one cheapest item
    with i \in {j \in DOMAIN basket : basket[j] = Min(Range(basket))} do
      total  := total - basket[i];
      basket := Remove(basket, i);
    end with;
  Receipt:
    assert Len(basket) = 2;
    assert total = SumSeq(basket);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The till always shows the sum of the basket.
TotalOK == total = SumSeq(basket)
\* No single item costs more than 3.
PricesOK == Len(basket) = 0 \/ Max(Range(basket)) <= 3
====
