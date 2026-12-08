---- MODULE TrafficLight1_NoFair ----
\* Lecture 06 -- a traffic light that cycles red -> green -> yellow -> red.
\* No fairness: the light is ALLOWED to stop changing (stutter) forever.
EXTENDS Integers

(*--algorithm traffic
variables
  light = "red";
begin
  Cycle:
    while TRUE do
      if light = "red" then
        light := "green";
      elsif light = "green" then
        light := "yellow";
      else
        light := "red";
      end if;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

AlwaysValid     == [](light \in {"red", "green", "yellow"})
EventuallyGreen == <>(light = "green")
====
