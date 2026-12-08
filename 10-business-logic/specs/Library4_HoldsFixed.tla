---- MODULE Library4_HoldsFixed ----
\* Lecture 10 -- feature 2, amended after talking to the customer.
\*   R2.1  (amended) A person can place a hold on a book that is not on
\*         the shelf, that they do not have, that is not reserved for
\*         them, and whose queue they are not in yet.
\*   R2.2  When a book with holds comes back, it is kept on the hold
\*         shelf for the first person in its hold queue.
\*   R2.3  That person can pick it up (and then has borrowed it).
\* TLC finds: if that person never comes, everyone behind waits forever.
EXTENDS Integers, Sequences, FiniteSets

CONSTANTS People, Books, NoOne     \* NoOne: a model value, "nobody"

(*--algorithm library
variables
  borrowed    = [p \in People |-> {}],    \* books each person has at home
  holds       = [b \in Books |-> <<>>],   \* hold queue of each book
  reservedFor = [b \in Books |-> NoOne];  \* who may pick it up from the hold shelf
define
  Loaned   == UNION {borrowed[p] : p \in People}
  Reserved == {b \in Books : reservedFor[b] /= NoOne}
  OnShelf  == Books \ (Loaned \union Reserved)
  InQueue(p, b) == \E i \in 1..Len(holds[b]) : holds[b][i] = p
  CanHold(p, b) ==                         \* R2.1 (amended)
    /\ b \notin OnShelf
    /\ b \notin borrowed[p]
    /\ reservedFor[b] /= p
    /\ ~InQueue(p, b)
end define;

process person \in People
begin
  Act:
    while TRUE do
      either   \* R1.1 borrow a book from the shelf
        with b \in OnShelf do
          borrowed[self] := borrowed[self] \union {b};
        end with;
      or       \* R2.1 place a hold
        with b \in {c \in Books : CanHold(self, c)} do
          holds[b] := Append(holds[b], self);
        end with;
      or       \* R2.3 pick up a book reserved for me
        with b \in {c \in Books : reservedFor[c] = self} do
          reservedFor[b] := NoOne;
          borrowed[self] := borrowed[self] \union {b};
        end with;
      end either;
    end while;
end process;

fair process book \in Books          \* R1.3 every loan ends eventually
begin
  Clock:
    while TRUE do
      \* R1.2 the loan ends, the book comes back ...
      with p \in {q \in People : self \in borrowed[q]} do
        borrowed[p] := borrowed[p] \ {self};
        if holds[self] /= <<>> then    \* R2.2 ... for the first in line
          reservedFor[self] := Head(holds[self]);
          holds[self] := Tail(holds[self]);
        end if;
      end with;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK ==
  /\ borrowed \in [People -> SUBSET Books]
  /\ holds \in [Books -> Seq(People)]
  /\ reservedFor \in [Books -> People \union {NoOne}]

\* A book is never with two people at the same time.
NoDoubleLoan ==
  \A p, q \in People : p /= q => borrowed[p] \intersect borrowed[q] = {}

\* A book on the hold shelf is not also at someone's home.
ReservedIsNotLoaned == Reserved \intersect Loaned = {}

\* What a hold queue is for: people waiting for a book they do not have.
NobodyWaitsForOwnBook ==
  \A p \in People, b \in Books :
     InQueue(p, b) => b \notin borrowed[p] /\ reservedFor[b] /= p

\* If people are waiting for a book, it is not on the open shelf.
NoWaitingForShelfBook == \A b \in OnShelf : holds[b] = <<>>

\* Every borrowed book eventually comes back.
BooksComeBack == \A b \in Books : (b \in Loaned) ~> (b \notin Loaned)

\* Everyone in a hold queue eventually gets the book reserved for them.
EveryHoldIsServed ==
  \A p \in People, b \in Books : InQueue(p, b) ~> (reservedFor[b] = p)
====
