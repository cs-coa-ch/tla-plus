---- MODULE ClientServer1_Reliable ----
\* Lecture 09 -- two communicating state machines.
\* The client sends one request and waits for an acknowledgement ("ack").
\* Channels are sequences: Append = send, Head/Tail = receive.
EXTENDS Sequences

(*--algorithm handshake
variables
  toServer = <<>>,      \* messages on their way to the server
  toClient = <<>>;      \* messages on their way to the client

fair process client = "client"
variables cstate = "idle";     \* "idle" -> "waiting" -> "done"
begin
  Request:
    toServer := Append(toServer, "req");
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
      toClient := Append(toClient, "ack");
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* The client eventually gets its answer.
ClientGetsAnswer == <>(cstate = "done")
====
