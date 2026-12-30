---- MODULE TrafficLightUnfair ----
\* Appendix B -- the same traffic light, but WITHOUT the fairness conjunct.
\* The light may stay red forever (stuttering): EventuallyGreen fails.

VARIABLE color

Init     == color = "red"
ToGreen  == color = "red"    /\ color' = "green"
ToYellow == color = "green"  /\ color' = "yellow"
ToRed    == color = "yellow" /\ color' = "red"
Next     == ToGreen \/ ToYellow \/ ToRed

Spec == Init /\ [][Next]_color             \* no WF_color(Next)

TypeOK          == color \in {"red", "green", "yellow"}
EventuallyGreen == []<>(color = "green")
====
