---- MODULE Halls ----
\* Lecture 04 -- two cinema halls of different size.
\* The same module Capacity is used twice, with different values for Limit.
EXTENDS Integers

Small == INSTANCE Capacity WITH Limit <- 2
Big   == INSTANCE Capacity WITH Limit <- 4

(*--algorithm halls
variables
  inSmall = 0,    \* people in the small hall
  inBig   = 0;    \* people in the big hall
begin
  Enter:
    while ~(Small!IsFull(inSmall) /\ Big!IsFull(inBig)) do
      either
        if ~Small!IsFull(inSmall) then inSmall := inSmall + 1; end if;
      or
        if ~Big!IsFull(inBig) then inBig := inBig + 1; end if;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

SeatsOK == Small!Fits(inSmall) /\ Big!Fits(inBig)
====
