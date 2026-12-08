---- MODULE Parking2_Bug ----
\* Lecture 03 -- same garage, with an off-by-one bug in the entry check.
EXTENDS Integers

(*--algorithm parking
variables cars = 0;
define
  Capacity      == 3
  Free          == Capacity - cars
  NeverOverfull == Free >= 0
end define;
begin
  Loop:
    while TRUE do
      either
        if Free >= 0 then         \* BUG: should be  Free > 0
          cars := cars + 1;
        end if;
      or
        if cars > 0 then
          cars := cars - 1;
        end if;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
