---- MODULE Library1_Checkout ----
\* Lecture 10 -- feature 1: checkout and return.
\*   R1.1  A person can borrow a book that is on the shelf.
\*   R1.2  A borrowed book is returned to the shelf.
\* Liveness "every borrowed book eventually comes back" FAILS:
\* nothing in R1 says that a person ever has to return a book.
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
process book \in Books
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
