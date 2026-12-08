---- MODULE TrafficLightPlusCal ----
\* Appendix C -- the same traffic light in PlusCal, for comparison.

(*--fair algorithm traffic_light
variables color = "red";
begin
  Cycle:
    while TRUE do
      if color = "red" then
        color := "green";
      elsif color = "green" then
        color := "yellow";
      else
        color := "red";
      end if;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK          == color \in {"red", "green", "yellow"}
EventuallyGreen == []<>(color = "green")
====
