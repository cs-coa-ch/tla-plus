---- MODULE ClientServer4_Dedup ----
\* Lecture 09 -- every retry carries the same request id ("r1").
\* The server remembers which ids it has already carried out and
\* only acknowledges duplicates again.
EXTENDS Integers, Sequences

CONSTANT MaxTries

(*--algorithm handshake
variables
  toServer = <<>>,      \* messages on their way to the server
  toClient = <<>>,      \* messages on their way to the client
  executed = 0,         \* how often the server carried out the request
  processed = {};       \* request ids the server has already carried out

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
    Send(toServer, "r1");          \* same id on every retry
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
      with id = Head(toServer) do
        toServer := Tail(toServer);
        if id \notin processed then      \* new request: carry it out
          executed := executed + 1;
          processed := processed \union {id};
        end if;
        Send(toClient, id);              \* always acknowledge
      end with;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The request is carried out at most once.
AtMostOnce == executed <= 1
====
