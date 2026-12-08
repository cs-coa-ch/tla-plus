---- MODULE Server1_DoNothing ----
\* Lecture 06 -- a server that does nothing passes every safety check.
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
====
