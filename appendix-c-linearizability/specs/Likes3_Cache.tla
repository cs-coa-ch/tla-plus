---- MODULE Likes3_Cache ----
\* Appendix C -- likes are atomic, but "get" is answered from a cache.
\* Bob asks AFTER Alice got her answer, and still sees the old number.
EXTENDS Integers, Sequences, FiniteSets, TLC

CONSTANTS
  Clients,      \* who sends a request
  Request       \* [Clients -> {"like", "get"}], one request per client

\* The scenario, see the .cfg
MCRequest == "alice" :> "like" @@ "bob" :> "get"
MCClients == DOMAIN MCRequest


(*--algorithm likes
variables
  likes = 0,        \* the counter on the server
  cached = 0,       \* an old copy of the counter, for fast answers
  done = <<>>;      \* client -> [answer, before], for the answered requests

process client \in Clients
begin
  Handle:
    if Request[self] = "like" then
      likes := likes + 1;
      done := done @@ (self :> [answer |-> likes, before |-> DOMAIN done]);
    else
      done := done @@ (self :> [answer |-> cached, before |-> DOMAIN done]);
    end if;
end process;

process refresher = "refresher"
begin
  Refresh:                          \* from time to time, update the copy
    cached := likes;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

-----------------------------------------------------------------------------
\* What ONE request does if nobody else is there.
RunOne(n, request) ==
  IF request = "like" THEN [likes |-> n + 1, answer |-> n + 1]
                      ELSE [likes |-> n,     answer |-> n]

\* Do the requests, run one after another in this order, give the same
\* answers and the same final counter as the real run?
RECURSIVE Explains(_, _)
Explains(order, n) ==
  IF order = <<>> THEN n = likes
  ELSE LET c == Head(order)
           r == RunOne(n, Request[c])
       IN  /\ done[c].answer = r.answer
           /\ Explains(Tail(order), r.likes)

\* All orders of the clients which respect "answered before sent".
Orders ==
  {o \in [1..Cardinality(Clients) -> Clients] :
     /\ \A i, j \in DOMAIN o : i # j => o[i] # o[j]
     /\ \A i, j \in DOMAIN o : i < j => o[j] \notin done[o[i]].before}

AllDone == DOMAIN done = Clients

Linearizable == AllDone => \E o \in Orders : Explains(o, 0)
====
