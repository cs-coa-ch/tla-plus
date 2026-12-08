---- MODULE ClientServer3_Retry ----
\* Lecture 09 -- the client retries after a timeout (at most MaxTries times).
\* BUG on purpose: a timeout does not mean "lost" -- the request may only be
\* slow. The server then performs the same request twice.
EXTENDS Integers, Sequences

CONSTANT MaxTries

(*--algorithm handshake
variables
  toServer = <<>>,      \* messages on their way to the server
  toClient = <<>>,      \* messages on their way to the client
  executed = 0;         \* how often the server carried out the request

macro Send(ch, m) begin
  either
    ch := Append(ch, m);     \* the message arrives in the channel
  or
    skip;                    \* the network lost it
  end either;
end macro;

process client = "client"
variables cstate = "idle", tries = 0;
begin
  Request:
    Send(toServer, "req");
    tries := tries + 1;
    cstate := "waiting";
  Wait:
    either     \* the answer arrives
      await toClient /= <<>>;
      toClient := Tail(toClient);
      cstate := "done";
    or         \* timeout: try again
      await tries < MaxTries;
      goto Request;
    end either;
end process;

process server = "server"
begin
  Serve:
    while TRUE do
      await toServer /= <<>>;
      toServer := Tail(toServer);
      executed := executed + 1;      \* e.g. "book the flight"
      Send(toClient, "ack");
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The request is carried out at most once.
AtMostOnce == executed <= 1
====
