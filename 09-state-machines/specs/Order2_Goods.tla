---- MODULE Order2_Goods ----
\* Lecture 09 -- the order life cycle, now also tracking where the money
\* and the goods are. The loop stops in a final state (no false deadlock).
\* The business rule "an unhappy customer gets a refund" allows a refund
\* after delivery -- without getting the goods back. TLC finds it.

(*--algorithm order
variables
  status = "created",
  money  = "customer",       \* who has the money:  "customer" or "shop"
  goods  = "shop";           \* where the goods are: "shop", "truck", "customer"
define
  Final == {"cancelled", "refunded", "completed"}
end define;
begin
  Loop:
    while status \notin Final do
      \* arrows: pay, cancel, ship, deliver, complete (= return period over), ...
      either await status = "created";   status := "paid";      money := "shop";
      or     await status = "created";   status := "cancelled";
      or     await status = "paid";      status := "shipped";   goods := "truck";
      or     await status = "shipped";   status := "delivered"; goods := "customer";
      or     await status = "delivered"; status := "completed";
      \* refund: "an unhappy customer gets the money back"
      or     await status \in {"paid", "delivered"};
             status := "refunded";  money := "customer";
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The customer never has both the goods and the money.
NoFreeGoods == goods = "customer" => money = "shop"
====
