---- MODULE Cinema2_Fixed ----
\* Lecture 04 -- cinema seat booking, fixed: when paying, the system checks
\* AGAIN (in the same step) that the seat is still free. If somebody else
\* was faster, the customer goes back to browsing.
\* The .cfg also uses symmetry: seats are interchangeable, customers too.
EXTENDS Integers, FiniteSets, TLC     \* TLC provides Permutations

CONSTANTS
  Seats,       \* the seats in the hall          (set of model values)
  Customers,   \* the people who want a ticket   (set of model values)
  NoSeat       \* "no seat chosen yet"           (a single model value)

ASSUME NoSeat \notin Seats    \* \notin means "is not an element of"

(*--algorithm cinema
variables
  sold   = [s \in Seats |-> {}],               \* who holds a ticket for seat s
  phase  = [c \in Customers |-> "browsing"],   \* "browsing", "chosen" or "done"
  choice = [c \in Customers |-> NoSeat];       \* the seat c is about to buy
define
  FreeSeats       == {s \in Seats : sold[s] = {}}
  NoDoubleBooking == \A s \in Seats : Cardinality(sold[s]) <= 1
end define;
begin
  Main:
    \* In every step, ONE customer who is not done does ONE thing.
    while \E c \in Customers : phase[c] /= "done" do
      with c \in {x \in Customers : phase[x] /= "done"} do
        if phase[c] = "browsing" then
          if FreeSeats = {} then
            phase[c] := "done";                \* sold out: go home
          else
            with s \in FreeSeats do            \* look at the seat map, pick a seat
              choice[c] := s;
              phase[c]  := "chosen";
            end with;
          end if;
        else
          \* phase[c] = "chosen": pay, but only if the seat is STILL free
          if sold[choice[c]] = {} then
            sold[choice[c]] := {c};
            phase[c] := "done";
          else
            phase[c] := "browsing";            \* too late: look again
          end if;
        end if;
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Renaming seats, or renaming customers, does not change the story.
Symm == Permutations(Seats) \union Permutations(Customers)
====
