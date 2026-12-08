---- MODULE Bank1_Invariant ----
\* Lecture 06 -- two transfers from Alice to Bob, each in two steps
\* (withdraw, then deposit). Between the steps the money is "in flight".
\* 'the total is always 20' as an INVARIANT: fails while money is in flight.
EXTENDS Integers

(*--algorithm bank
variables
  alice = 10,
  bob = 10;

process transfer \in 1..2
variables
  amount \in 1..2;          \* every transfer moves 1 or 2 CHF
begin
  Withdraw:
    alice := alice - amount;
  Deposit:
    bob := bob + amount;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

Consistent == alice + bob = 20

\* "Eventually the books are balanced -- and stay balanced."
EventuallyConsistent == <>[](alice + bob = 20)
====
