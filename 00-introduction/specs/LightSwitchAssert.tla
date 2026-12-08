---- MODULE LightSwitchAssert ----
\* Lecture 00 -- same as LightSwitch, plus a (wrong!) belief about the result.
EXTENDS Integers, TLC   \* TLC is needed for `assert`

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
  Check:
    assert light = "off";   \* "after three presses the light is off" -- is it?
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
