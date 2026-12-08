---- MODULE ClientServer2_Lossy ----
\* Lecture 09 -- the same handshake over a network that may lose messages.
\* Message loss is just nondeterminism: `Send` either appends or does nothing.
\* TLC finds a behaviour in which the client waits forever.
EXTENDS Sequences

(*--algorithm handshake
variables
  toServer = <<>>,      \* messages on their way to the server
  toClient = <<>>;      \* messages on their way to the client

macro Send(ch, m) begin
  either
    ch := Append(ch, m);     \* the message arrives in the channel
  or
    skip;                    \* the network lost it
  end either;
end macro;

fair process client = "client"
variables cstate = "idle";     \* "idle" -> "waiting" -> "done"
begin
  Request:
    Send(toServer, "req");
    cstate := "waiting";
  Receive:
    await toClient /= <<>>;
    toClient := Tail(toClient);
    cstate := "done";
end process;

fair process server = "server"
begin
  Serve:
    while TRUE do
      await toServer /= <<>>;
      toServer := Tail(toServer);
      Send(toClient, "ack");
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The client eventually gets its answer.
ClientGetsAnswer == <>(cstate = "done")
====
