---- MODULE ClickOneStep ----
\* Lecture 02 -- why labels matter (1/2).
\* Counting a click and logging it happen in ONE step.
EXTENDS Integers, Sequences

(*--algorithm click
variables
  count = 0,
  log = <<>>;
begin
  Click:
    while count < 2 do
      count := count + 1;
      log := Append(log, "click");
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

LogMatches == Len(log) = count
====
