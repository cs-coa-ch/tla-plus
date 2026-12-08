---- MODULE RequestResponse2_Fair ----
\* Lecture 06 -- request/response. Two clients each send one request,
\* a server answers requests from its inbox.
\* Now the server is fair, too: every request is answered.
EXTENDS Integers

Clients == {"alice", "bob"}

(*--algorithm request_response
variables
  inbox = {},         \* clients waiting for an answer
  answered = {};      \* clients that got their answer

fair process client \in Clients
begin
  Ask:
    inbox := inbox \union {self};
  WaitAnswer:
    await self \in answered;
end process;

fair process server = "server"
begin
  Serve:
    while answered /= Clients do
      with c \in inbox do           \* blocks while the inbox is empty
        inbox := inbox \ {c};
        answered := answered \union {c};
      end with;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Every request is eventually answered.
EveryRequestAnswered ==
  \A c \in Clients : (c \in inbox) ~> (c \in answered)
====
