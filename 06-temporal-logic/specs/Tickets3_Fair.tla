---- MODULE Tickets3_Fair ----
\* Lecture 06 -- two orders for concert tickets, each in two steps
\* (reserve, then send). Between the steps the tickets are "on their way".
\* fair orders: in the end no ticket is missing, and every order is completed.
EXTENDS Integers

(*--algorithm tickets
variables
  free = 10,                \* tickets the box office still has
  sent = 0;                 \* tickets e-mailed to customers

fair process order \in 1..2
variables
  wanted \in 1..2;          \* every order is for 1 or 2 tickets
begin
  Reserve:
    free := free - wanted;
  Send:
    sent := sent + wanted;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoneMissing == free + sent = 10

\* "In the end, no ticket is missing -- and it stays that way."
AllArriveInTheEnd == <>[](free + sent = 10)
====
