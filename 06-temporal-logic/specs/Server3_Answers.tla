---- MODULE Server3_Answers ----
\* Lecture 06 -- a real server -- but without fairness it may stutter forever.
EXTENDS Integers

(*--algorithm answering
variables
  answer = "none";

process server = "server"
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
