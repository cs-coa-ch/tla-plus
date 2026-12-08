---- MODULE Order3_Returns ----
\* Lecture 09 -- fixed order life cycle: after delivery, money only goes back
\* once the goods are back ("returning" -> "returned" -> "refunded").
\* Also checks the liveness property "every order eventually finishes".

(*--fair algorithm order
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
      \* return, then receive the goods back
      or     await status = "delivered"; status := "returning"; goods := "truck";
      or     await status = "returning"; status := "returned";  goods := "shop";
      \* refund: only before shipping, or after the goods are back
      or     await status \in {"paid", "returned"};
             status := "refunded";  money := "customer";
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The customer never has both the goods and the money.
NoFreeGoods == goods = "customer" => money = "shop"

\* Every order eventually reaches a final state.
EventuallyFinished == <>(status \in Final)
====
