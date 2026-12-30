---- MODULE TrafficLight ----
\* Appendix B -- a traffic light in raw TLA+, with fairness and liveness.

VARIABLE color

Init     == color = "red"
ToGreen  == color = "red"    /\ color' = "green"
ToYellow == color = "green"  /\ color' = "yellow"
ToRed    == color = "yellow" /\ color' = "red"
Next     == ToGreen \/ ToYellow \/ ToRed

Spec == Init /\ [][Next]_color /\ WF_color(Next)

TypeOK          == color \in {"red", "green", "yellow"}
EventuallyGreen == []<>(color = "green")    \* green again and again
====
