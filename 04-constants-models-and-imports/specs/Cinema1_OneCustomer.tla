---- MODULE Cinema1_OneCustomer ----
\* Lecture 04 -- cinema seat booking. A customer first picks a free seat
\* and pays for it in a LATER step. Is a seat ever sold twice?
\* Same spec as Cinema1_DoubleBooking, but the .cfg has only ONE customer:
\* TLC reports no error -- the model is too small to show the bug!
EXTENDS Integers, FiniteSets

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
          \* phase[c] = "chosen": pay for the seat picked earlier
          sold[choice[c]] := sold[choice[c]] \union {c};
          phase[c] := "done";
        end if;
      end with;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
