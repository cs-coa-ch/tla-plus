---- MODULE Philosophers3_Polite ----
\* Lecture 05 -- another fix, using `goto`: if the right fork is taken,
\* a polite philosopher puts the left fork back and starts over.
EXTENDS Integers

CONSTANT N

LeftFork(p)  == p
RightFork(p) == IF p = N THEN 1 ELSE p + 1

(*--algorithm philosophers_polite
variables
  forks = [f \in 1..N |-> 0];

process phil \in 1..N
begin
  Think:
    while TRUE do
      TakeLeft:
        await forks[LeftFork(self)] = 0;
        forks[LeftFork(self)] := self;
      TakeRight:
        if forks[RightFork(self)] = 0 then
          forks[RightFork(self)] := self;
        else
          forks[LeftFork(self)] := 0;     \* give the left fork back ...
          goto Think;                     \* ... and start again
        end if;
      Eat:                                \* label needed after an `if` with `goto`
        skip;
      PutLeft:
        forks[LeftFork(self)] := 0;
      PutRight:
        forks[RightFork(self)] := 0;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

NoNeighboursEat ==
  \A p \in 1..N : ~(pc[p] = "Eat" /\ pc[RightFork(p)] = "Eat")
====
