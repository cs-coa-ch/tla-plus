---- MODULE QueueAtCounter ----
\* Lecture 02 -- either/or with sequences: a queue at a post-office counter.
\* Three customers arrive; one clerk serves them in order.
\* There is room for only 2 people to wait. Is that enough?
EXTENDS Integers, Sequences

(*--algorithm queue_at_counter
variables
  queue = <<>>,        \* waiting customers; queue[1] is at the front
  arrived = 0,
  served = 0;
begin
  Office:
    while served < 3 do
      either
        \* a new customer arrives (if anyone is left to arrive)
        if arrived < 3 then
          queue := Append(queue, arrived + 1);
          arrived := arrived + 1;
        end if;
      or
        \* the clerk serves the customer at the front
        if Len(queue) > 0 then
          queue := Tail(queue);
          served := served + 1;
        end if;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

RoomToWait == Len(queue) <= 2
====
