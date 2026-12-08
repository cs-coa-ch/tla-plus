---- MODULE Philosophers1_Deadlock ----
\* Lecture 05 -- dining philosophers. N philosophers sit around a round
\* table with one fork between neighbours. Everybody first takes the LEFT
\* fork, then the RIGHT one. -> Deadlock when all hold their left fork.
EXTENDS Integers

CONSTANT N                     \* number of philosophers (and forks)

LeftFork(p)  == p
RightFork(p) == IF p = N THEN 1 ELSE p + 1

(*--algorithm philosophers
variables
  forks = [f \in 1..N |-> 0];  \* 0 = on the table, otherwise: who holds it

process phil \in 1..N
begin
  Think:
    while TRUE do
      TakeLeft:
        await forks[LeftFork(self)] = 0;
        forks[LeftFork(self)] := self;
      TakeRight:
        await forks[RightFork(self)] = 0;
        forks[RightFork(self)] := self;
      Eat:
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
====
