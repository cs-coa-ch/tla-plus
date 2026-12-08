---- MODULE TwoDice ----
\* Lecture 02 -- two dice: 36 initial states.
\* Belief: "you can never roll 12". TLC finds the one unlucky combination.
EXTENDS Integers, TLC

(*--algorithm two_dice
variables
  d1 \in 1..6,
  d2 \in 1..6;
begin
  Check:
    assert d1 + d2 /= 12;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
