---- MODULE Philosophers1_WeakFair ----
\* Lecture 06 -- the deadlock-free dining philosophers from lecture 5
\* (everybody takes the smaller-numbered fork first).
\* WEAK fairness: a philosopher can starve (the fork is free only now and then).
EXTENDS Integers

CONSTANT N

LeftFork(p)  == p
RightFork(p) == IF p = N THEN 1 ELSE p + 1
First(p)  == IF LeftFork(p) < RightFork(p) THEN LeftFork(p) ELSE RightFork(p)
Second(p) == IF LeftFork(p) < RightFork(p) THEN RightFork(p) ELSE LeftFork(p)

(*--algorithm philosophers
variables
  forks = [f \in 1..N |-> 0];  \* 0 = on the table, otherwise: who holds it

fair process phil \in 1..N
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

\* Every philosopher eats again and again (nobody starves).
NobodyStarves == \A p \in 1..N : []<>(pc[p] = "Eat")
====
