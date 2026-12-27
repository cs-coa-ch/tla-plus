---- MODULE Sequences2_Select ----
\* Lecture 03 -- parts of a sequence: SubSeq, SelectSeq, LAMBDA.
EXTENDS Integers, Sequences, TLC

Temps == <<18, 25, 31, 12, 28>>

IsWarm(t) == t > 20
RemoveAt(s, n) == SubSeq(s, 1, n - 1) \o SubSeq(s, n + 1, Len(s))

(*--algorithm playground
begin
  Check:
    assert SubSeq(Temps, 2, 4) = <<25, 31, 12>>;
    assert SubSeq(Temps, 3, 2) = <<>>;
    assert SelectSeq(Temps, IsWarm) = <<25, 31, 28>>;
    assert SelectSeq(Temps, LAMBDA t : t > 20) = <<25, 31, 28>>;
    assert RemoveAt(Temps, 2) = <<18, 31, 12, 28>>;
    assert RemoveAt(Temps, 1) = <<25, 31, 12, 28>>;
    assert RemoveAt(Temps, 5) = <<18, 25, 31, 12>>;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
