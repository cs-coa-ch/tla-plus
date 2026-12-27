---- MODULE Buffer4_Clock ----
\* Lecture 05 -- the hungry customer again, but now a clock on the wall keeps
\* ticking. TLC finds no deadlock, although the customer is stuck.
\* ENABLED lets us say in an invariant: "the customer cannot move".
EXTENDS Integers, Sequences

CONSTANTS
  Capacity,     \* how many loaves fit on the shelf
  Items         \* how many loaves the baker bakes in total

(*--algorithm bakery_shelf
variables
  shelf = <<>>,     \* loaves on the shelf, oldest first
  baked = 0,
  hour = 0;

process baker = "baker"
begin
  Bake:
    while baked < Items do
      Put:
        await Len(shelf) < Capacity;    \* wait for space
        shelf := Append(shelf, baked + 1);
        baked := baked + 1;
    end while;
end process;

process customer = "customer"
begin
  Buy:
    while TRUE do                       \* never satisfied!
      Take:
        await shelf /= <<>>;            \* wait for bread
        shelf := Tail(shelf);
    end while;
end process;

process clock = "clock"
begin
  Tick:
    while TRUE do
      hour := (hour + 1) % 12;          \* always possible
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

BoundedShelf == Len(shelf) <= Capacity

\* If the baker is done, the customer must still be able to move.
CustomerNotStuck == pc["baker"] = "Done" => ENABLED customer
====
