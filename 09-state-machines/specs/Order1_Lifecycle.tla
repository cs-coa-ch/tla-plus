---- MODULE Order1_Lifecycle ----
\* Lecture 09 -- the life cycle of an online order, straight from the whiteboard.
\* Translated with the recipe: one `while TRUE`, one `either` branch per arrow.
\* TLC reports a DEADLOCK: "cancelled" and "refunded" have no outgoing arrows.

(*--algorithm order
variables
  status = "created";
begin
  Loop:
    while TRUE do
      either   await status = "created";  status := "paid";        \* pay
      or       await status = "created";  status := "cancelled";   \* cancel
      or       await status = "paid";     status := "shipped";     \* ship
      or       await status = "shipped";  status := "delivered";   \* deliver
      or       await status \in {"paid", "delivered"};
                                          status := "refunded";    \* refund
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == status \in {"created", "paid", "shipped", "delivered",
                      "cancelled", "refunded"}
====
