---- MODULE Server4_Fair ----
\* Lecture 06 -- a fair server: if it can answer, it eventually does.
EXTENDS Integers

(*--algorithm answering
variables
  answer = "none";

fair process server = "server"
begin
  Answer:
    answer := "42";
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Safety: the server never gives a wrong answer.
NoWrongAnswer == answer \in {"none", "42"}

\* Liveness: the server eventually answers.
EventuallyAnswered == <>(answer = "42")
====
