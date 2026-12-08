---- MODULE CoffeeMachineMacro ----
\* Lecture 02 -- the coffee machine, fixed, with a macro.
\* The machine only brews if there is enough water.
EXTENDS Integers

(*--algorithm coffee_machine_macro
variables
  water = 5,
  cups = 0,
  customers = 0;

macro brew(units) begin
  if water >= units then
    water := water - units;
    cups := cups + 1;
  end if;
end macro;

begin
  Serve:
    while customers < 3 do
      either
        brew(1);               \* espresso
      or
        brew(2);               \* lungo
      end either;
      customers := customers + 1;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EnoughWater == water >= 0
====
