---- MODULE Wish2_NothingForgotten ----
\* Lecture 10 -- wishes in a family. Feature 1, amended:
\*   R1.4  Every question gets an answer, and a yes means yes.
\* In the spec, this is the word "fair". All properties hold.

Kids    == {"lia", "tom"}
Parents == {"mum", "dad"}

(*--algorithm wishes
variables
  \* answer[k][p]: what parent p said to child k
  answer = [k \in Kids |-> [p \in Parents |-> "none"]],
  got = [k \in Kids |-> FALSE];          \* did the child get the money?

\* Children act when they like (no fairness).
process kid \in Kids
begin
  Kid:
    while TRUE do
      \* R1.1 ask one parent
      with p \in Parents do
        await \A q \in Parents : answer[self][q] = "none";
        answer[self][p] := "asked";
      end with;
    end while;
end process;

\* R1.4 Parents do not forget: that is why they are fair.
fair process parent \in Parents
begin
  Parent:
    while TRUE do
      either   \* R1.2 say yes
        with k \in {c \in Kids : answer[c][self] = "asked"} do
          answer[k][self] := "yes";
        end with;
      or       \* R1.2 say no
        with k \in {c \in Kids : answer[c][self] = "asked"} do
          answer[k][self] := "no";
        end with;
      or       \* R1.3 give the money to a child
        with k \in {c \in Kids : answer[c][self] = "yes" /\ ~got[c]} do
          got[k] := TRUE;
        end with;
      end either;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* A child only gets money if a parent said yes.
MoneyOnlyAfterYes ==
  \A k \in Kids : got[k] => \E p \in Parents : answer[k][p] = "yes"

\* Every question gets an answer at some point.
EveryQuestionIsAnswered ==
  \A k \in Kids, p \in Parents :
    (answer[k][p] = "asked") ~> (answer[k][p] \in {"yes", "no"})

\* Who hears a yes also gets the money at some point.
YesMeansYes ==
  \A k \in Kids, p \in Parents : (answer[k][p] = "yes") ~> got[k]
====
