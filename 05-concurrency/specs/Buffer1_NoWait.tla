---- MODULE Buffer1_NoWait ----
\* Lecture 05 -- producer/consumer: a baker, a customer and a small shelf.
\* The baker does NOT wait for space on the shelf.
EXTENDS Integers, Sequences

CONSTANTS
  Capacity,     \* how many loaves fit on the shelf
  Items         \* how many loaves the baker bakes in total

(*--algorithm bakery_shelf
variables
  shelf = <<>>,     \* loaves on the shelf, oldest first
  baked = 0,
  eaten = 0;

process baker = "baker"
begin
  Bake:
    while baked < Items do
      Put:
        shelf := Append(shelf, baked + 1);
        baked := baked + 1;
    end while;
end process;

process customer = "customer"
begin
  Buy:
    while eaten < Items do
      Take:
        await shelf /= <<>>;            \* wait for bread
        shelf := Tail(shelf);
        eaten := eaten + 1;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The shelf never holds more than it can.
BoundedShelf == Len(shelf) <= Capacity
====
