---- MODULE CoffeeMachine ----
\* Lecture 02 -- nondeterminism with either/or.
\* Three customers; each orders an espresso (1 unit of water)
\* or a lungo (2 units). The tank holds 5 units.
\* Only ONE of the 8 combinations runs the tank dry: lungo, lungo, lungo.
EXTENDS Integers

(*--algorithm coffee_machine
variables
  water = 5,
  cups = 0;
begin
  Serve:
    while cups < 3 do
      either
        water := water - 1;    \* espresso
      or
        water := water - 2;    \* lungo
      end either;
      cups := cups + 1;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EnoughWater == water >= 0
====
