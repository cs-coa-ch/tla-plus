---- MODULE Server2_DoNothingLive ----
\* Lecture 06 -- the lazy server, now with a liveness property: caught!
EXTENDS Integers

(*--algorithm answering
variables
  answer = "none";

process server = "server"
begin
  Idle:
    skip;            \* a very lazy server: it never answers
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Safety: the server never gives a wrong answer.
NoWrongAnswer == answer \in {"none", "42"}

\* Liveness: the server eventually answers.
EventuallyAnswered == <>(answer = "42")
====
