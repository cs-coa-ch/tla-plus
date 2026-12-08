---- MODULE LightSwitchRaw ----
\* Appendix C -- the light switch written directly in TLA+.
\* This is what the PlusCal translator generates for LightSwitch.tla
\* (lightly formatted, comments added). No PlusCal here.
EXTENDS Integers

VARIABLES light, presses, pc       \* pc: added by the translator

vars == << light, presses, pc >>   \* all variables, as one tuple

Init == /\ light = "off"
        /\ presses = 0
        /\ pc = "Press"

\* One action per label. Primed = value in the NEXT state.
Press == /\ pc = "Press"
         /\ IF presses < 3
               THEN /\ IF light = "off"
                          THEN light' = "on"
                          ELSE light' = "off"
                    /\ presses' = presses + 1
                    /\ pc' = "Press"
               ELSE /\ pc' = "Done"
                    /\ UNCHANGED << light, presses >>

\* When the algorithm is done, allow "nothing changes" steps forever,
\* so that TLC does not report a deadlock.
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Press \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

TypeOK ==
  /\ light \in {"on", "off"}
  /\ presses \in 0..3
====
