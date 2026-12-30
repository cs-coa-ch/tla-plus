---- MODULE Wish6_NotAfterNo ----
\* Lecture 10 -- wishes in a family. Feature 3, first idea of the family:
\* after a no, a child may not ask the other parent.
\* ParentsAgree still FAILS: the child asks both BEFORE the first answer.
EXTENDS Integers

CONSTANTS Prices            \* what a wish can cost

Kids    == {"lia", "tom"}
Parents == {"mum", "dad"}

(*--algorithm wishes
variables
  \* answer[k][p]: what parent p said to child k
  answer = [k \in Kids |-> [p \in Parents |-> "none"]],
  got = [k \in Kids |-> FALSE],          \* did the child get the money?
  price \in [Kids -> Prices],             \* what the wish costs
  agreed = [k \in Kids |-> 0];            \* the price when a parent said yes
define
  Answered(k) == \E p \in Parents : answer[k][p] \in {"yes", "no"}
end define;

\* Children act when they like (no fairness).
process kid \in Kids
begin
  Kid:
    while TRUE do
      either   \* R3 ask a parent, or both
        with p \in Parents do
          await answer[self][p] = "none"
                /\ \A q \in Parents : answer[self][q] /= "no";
          answer[self][p] := "asked";
        end with;
      or       \* R2 change the wish, until I have an answer
        await ~Answered(self);
        with c \in Prices do
          price[self] := c;
        end with;
      end either;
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
          agreed[k] := price[k];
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

\* The child buys what the parent said yes to.
WishAsAgreed == \A k \in Kids : got[k] => price[k] = agreed[k]

\* Nobody hears a yes from one parent and a no from the other.
ParentsAgree ==
  \A k \in Kids : ~(\E p, q \in Parents : answer[k][p] = "yes" /\ answer[k][q] = "no")

\* Every question gets an answer at some point.
EveryQuestionIsAnswered ==
  \A k \in Kids, p \in Parents :
    (answer[k][p] = "asked") ~> (answer[k][p] \in {"yes", "no"})

\* Who hears a yes also gets the money at some point.
YesMeansYes ==
  \A k \in Kids, p \in Parents : (answer[k][p] = "yes") ~> got[k]
====
