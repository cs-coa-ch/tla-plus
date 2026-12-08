---- MODULE Refine1_Warehouse ----
\* Lecture 09 -- refinement taster.
\* The warehouse sees MORE states than the customer ("picking", "packed").
\* Every warehouse state maps to a customer-visible (abstract) state.
\* With a "history" variable absPrev we check: every warehouse step looks,
\* from the customer's point of view, like an allowed arrow -- or like
\* nothing happened at all.

(*--algorithm warehouse
variables
  status  = "created",
  absPrev = "open";          \* the abstract state BEFORE the last step
define
  \* the mapping: detailed state -> abstract state
  Abstract(s) ==
    CASE s = "created"                                   -> "open"
      [] s \in {"paid", "picking", "packed", "shipped"}  -> "paid"
      [] s = "delivered"                                 -> "delivered"
      [] s = "cancelled"                                 -> "cancelled"
      [] s = "refunded"                                  -> "refunded"
  \* the arrows of the abstract (customer) machine
  AbsArrows == { <<"open", "paid">>,      <<"open", "cancelled">>,
                 <<"paid", "delivered">>, <<"paid", "refunded">> }
  Final == {"delivered", "cancelled", "refunded"}
end define;
begin
  Loop:
    while status \notin Final do
      absPrev := Abstract(status);     \* remember where we were (abstractly)
      either   await status = "created";  status := "paid";
      or       await status = "created";  status := "cancelled";
      or       await status = "paid";     status := "picking";
      or       await status = "picking";  status := "packed";
      or       await status = "packed";   status := "shipped";
      or       await status = "shipped";  status := "delivered";
      or       await status \in {"paid", "picking"};  status := "refunded";
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Each step is either invisible to the customer (same abstract state)
\* or an arrow of the abstract machine.
StepIsAllowed ==
  \/ absPrev = Abstract(status)
  \/ <<absPrev, Abstract(status)>> \in AbsArrows
====
