---- MODULE Parking1_Define ----
\* Lecture 03 -- a `define` block: operators that may look at variables.
\* A small parking garage: cars arrive and leave, at most Capacity cars.
EXTENDS Integers

(*--algorithm parking
variables cars = 0;
define
  Capacity      == 3
  Free          == Capacity - cars       \* uses the variable `cars`
  NeverOverfull == Free >= 0             \* used as invariant in the .cfg
end define;
begin
  Loop:
    while TRUE do
      either
        if Free > 0 then          \* arrive, but only if there is room
          cars := cars + 1;
        end if;
      or
        if cars > 0 then          \* leave
          cars := cars - 1;
        end if;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
