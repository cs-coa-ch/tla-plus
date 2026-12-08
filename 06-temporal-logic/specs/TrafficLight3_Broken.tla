---- MODULE TrafficLight3_Broken ----
\* Lecture 06 -- a fair traffic light that may BREAK: instead of turning
\* green it may start blinking ("flash" <-> "dark") forever.
EXTENDS Integers

(*--fair algorithm traffic_broken
variables
  light = "red";
begin
  Cycle:
    while TRUE do
      if light = "red" then
        either
          light := "green";
        or
          light := "flash";       \* broken: starts blinking
        end either;
      elsif light = "green" then
        light := "yellow";
      elsif light = "yellow" then
        light := "red";
      elsif light = "flash" then
        light := "dark";
      else
        light := "flash";         \* "dark" -> "flash" -> "dark" -> ...
      end if;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EventuallyGreen == <>(light = "green")
====
