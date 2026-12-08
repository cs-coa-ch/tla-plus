---- MODULE Library2_LoanPeriod ----
\* Lecture 10 -- feature 1, amended after talking to the customer.
\*   R1.1  A person can borrow a book that is on the shelf.
\*   R1.2  A borrowed book is returned to the shelf.
\*   R1.3  (new) Every loan ends eventually: the loan period is limited.
\* R1.3 is modelled as fairness of the book processes.
EXTENDS Integers, FiniteSets

CONSTANTS People, Books

(*--algorithm library
variables
  borrowed = [p \in People |-> {}];     \* books each person has at home
define
  Loaned  == UNION {borrowed[p] : p \in People}
  OnShelf == Books \ Loaned
end define;

\* People act when they like (no fairness).
process person \in People
begin
  Act:
    while TRUE do
      \* R1.1 borrow a book from the shelf
      with b \in OnShelf do
        borrowed[self] := borrowed[self] \union {b};
      end with;
    end while;
end process;

\* One process per book: "the loan of this book ends".
\* R1.3: fair -- a loan cannot last forever.
fair process book \in Books
begin
  Clock:
    while TRUE do
      \* R1.2 the book comes back to the shelf
      with p \in {q \in People : self \in borrowed[q]} do
        borrowed[p] := borrowed[p] \ {self};
      end with;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == borrowed \in [People -> SUBSET Books]

\* A book is never with two people at the same time.
NoDoubleLoan ==
  \A p, q \in People : p /= q => borrowed[p] \intersect borrowed[q] = {}

\* Every borrowed book eventually comes back.
BooksComeBack == \A b \in Books : (b \in Loaned) ~> (b \notin Loaned)
====
