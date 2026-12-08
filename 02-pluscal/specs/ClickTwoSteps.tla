---- MODULE ClickTwoSteps ----
\* Lecture 02 -- why labels matter (2/2).
\* The same, but counting and logging are TWO steps.
\* In the state between them, the log is behind: LogMatches fails.
EXTENDS Integers, Sequences

(*--algorithm click
variables
  count = 0,
  log = <<>>;
begin
  Click:
    while count < 2 do
      count := count + 1;
  Log:
      log := Append(log, "click");
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

LogMatches == Len(log) = count
====
