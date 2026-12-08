---- MODULE Library9_NoHoldAtLimit ----
\* Lecture 10 -- feature 4, the customer's first idea for a fix:
\* "people at their limit may not place holds".
\*   R1    Borrow from the shelf; every loan ends eventually.
\*   R2    Holds: queue per book; the first in line gets it reserved.
\*   R3    Uncollected reservations expire; the next in line gets the book.
\*   R4    A person may have at most Limit books at a time (shelf and pickup).
\*   R4.2  (customer's idea) Only people below the limit can place a hold.
\* TLC finds: still broken -- place the hold first, borrow another book later.
EXTENDS Integers, Sequences, FiniteSets

CONSTANTS People, Books, NoOne,    \* NoOne: a model value, "nobody"
          Limit                     \* R4: maximum number of books per person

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
      either   \* R1.1 borrow a book from the shelf (R4: below the limit)
        await Cardinality(borrowed[self]) < Limit;
        with b \in OnShelf do
          borrowed[self] := borrowed[self] \union {b};
        end with;
      or       \* R2.1 place a hold (customer's fix: only below the limit)
        await Cardinality(borrowed[self]) < Limit;
        with b \in {c \in Books : CanHold(self, c)} do
          holds[b] := Append(holds[b], self);
        end with;
      or       \* R2.3 pick up a book reserved for me (R4: below the limit)
        await Cardinality(borrowed[self]) < Limit;
        with b \in {c \in Books : reservedFor[c] = self} do
          reservedFor[b] := NoOne;
          borrowed[self] := borrowed[self] \union {b};
        end with;
      end either;
    end while;
end process;

fair process book \in Books          \* R1.3, R3: time passes
begin
  Clock:
    while TRUE do
      either   \* R1.2 the loan ends, the book comes back ...
        with p \in {q \in People : self \in borrowed[q]} do
          borrowed[p] := borrowed[p] \ {self};
          if holds[self] /= <<>> then    \* R2.2 ... for the first in line
            reservedFor[self] := Head(holds[self]);
            holds[self] := Tail(holds[self]);
          end if;
        end with;
      or       \* R3 a reservation that is not picked up expires ...
        await reservedFor[self] /= NoOne;
        if holds[self] /= <<>> then    \* ... the next in line gets it
          reservedFor[self] := Head(holds[self]);
          holds[self] := Tail(holds[self]);
        else                           \* ... or it goes back to the shelf
          reservedFor[self] := NoOne;
        end if;
      end either;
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

\* R4: nobody has more than Limit books at home.
WithinLimit == \A p \in People : Cardinality(borrowed[p]) <= Limit

\* "When your reserved book arrives, you can pick it up."
ReservedCanPickUp ==
  \A b \in Reserved : Cardinality(borrowed[reservedFor[b]]) < Limit

\* Every borrowed book eventually comes back.
BooksComeBack == \A b \in Books : (b \in Loaned) ~> (b \notin Loaned)

\* Everyone in a hold queue eventually gets the book reserved for them.
EveryHoldIsServed ==
  \A p \in People, b \in Books : InQueue(p, b) ~> (reservedFor[b] = p)
====
