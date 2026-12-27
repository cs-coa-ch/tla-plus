---- MODULE Likes1_Race ----
\* Appendix D -- a server which counts likes. It reads the counter in one step
\* and writes it in the next. Its answers cannot be explained by any order.
EXTENDS Integers, Sequences, FiniteSets, TLC

CONSTANTS
  Clients,      \* who sends a request
  Request       \* [Clients -> {"like", "get"}], one request per client

\* The scenario, see the .cfg
MCRequest == "alice" :> "like" @@ "bob" :> "like"
MCClients == DOMAIN MCRequest


(*--algorithm likes
variables
  likes = 0,        \* the counter on the server
  done = <<>>;      \* client -> [answer, before], for the answered requests

process client \in Clients
variables seen = 0, before = {};
begin
  Read:                             \* the request arrives
    before := DOMAIN done;          \* who already has an answer?
    seen := likes;
  Write:                            \* the answer leaves
    if Request[self] = "like" then
      seen := seen + 1;
      likes := seen;
    end if;
    done := done @@ (self :> [answer |-> seen, before |-> before]);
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
