---- MODULE Philosophers2_Ordered ----
\* Lecture 05 -- dining philosophers, fixed: every philosopher first takes
\* the fork with the SMALLER number. No cycle of waiting -> no deadlock.
EXTENDS Integers

CONSTANT N

LeftFork(p)  == p
RightFork(p) == IF p = N THEN 1 ELSE p + 1
First(p)  == IF LeftFork(p) < RightFork(p) THEN LeftFork(p) ELSE RightFork(p)
Second(p) == IF LeftFork(p) < RightFork(p) THEN RightFork(p) ELSE LeftFork(p)

(*--algorithm philosophers_ordered
variables
  forks = [f \in 1..N |-> 0];

process phil \in 1..N
begin
  Think:
    while TRUE do
      TakeFirst:
        await forks[First(self)] = 0;
        forks[First(self)] := self;
      TakeSecond:
        await forks[Second(self)] = 0;
        forks[Second(self)] := self;
      Eat:
        skip;
      PutFirst:
        forks[First(self)] := 0;
      PutSecond:
        forks[Second(self)] := 0;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Neighbours never eat at the same time (they share a fork).
NoNeighboursEat ==
  \A p \in 1..N : ~(pc[p] = "Eat" /\ pc[RightFork(p)] = "Eat")
====
