---- MODULE Weather ----
\* Lecture 02 -- if / elsif / else, and skip.
EXTENDS Integers, TLC

(*--algorithm weather
variables
  temp = 15,           \* degrees Celsius
  raining = FALSE,
  advice = "",
  umbrella = FALSE;
begin
  Decide:
    if temp < 10 then
      advice := "coat";
    elsif temp < 20 then
      advice := "jacket";
    else
      advice := "t-shirt";
    end if;
  Rain:
    if raining then
      umbrella := TRUE;
    else
      skip;            \* do nothing
    end if;
  Check:
    assert advice = "jacket";
    assert umbrella = FALSE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
