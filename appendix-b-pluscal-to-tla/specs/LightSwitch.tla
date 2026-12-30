---- MODULE LightSwitch ----
\* Appendix B -- copied from 00-introduction: our very first spec.
\* A person presses a light switch three times.
EXTENDS Integers

(*--algorithm light_switch
variables
  light = "off",
  presses = 0;
begin
  Press:
    while presses < 3 do
      if light = "off" then
        light := "on";
      else
        light := "off";
      end if;
      presses := presses + 1;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* "Type invariant": the variables only ever hold sensible values.
TypeOK ==
  /\ light \in {"on", "off"}
  /\ presses \in 0..3
====
