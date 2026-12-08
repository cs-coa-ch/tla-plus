---- MODULE TrafficLight2_Fair ----
\* Lecture 06 -- the same traffic light, but as a FAIR algorithm:
\* if it can take a step, it eventually does.
EXTENDS Integers

(*--fair algorithm traffic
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

AlwaysValid       == [](light \in {"red", "green", "yellow"})
EventuallyGreen   == <>(light = "green")
GreenAgainAndAgain == []<>(light = "green")
RedLeadsToGreen   == (light = "red") ~> (light = "green")
====
