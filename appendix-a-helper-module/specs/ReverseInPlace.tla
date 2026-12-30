---- MODULE ReverseInPlace ----
\* Appendix A -- an algorithm in a file of its own. It reverses a sequence
\* by swapping the two ends. We check it against Reverse from Utils.
\* Other specs do not need this file: they use Reverse.
EXTENDS Integers, Sequences, TLC, Utils

SmallSeqs == UNION {[1..n -> 0..2] : n \in 0..4}

(*--algorithm reverse_in_place
variables input \in SmallSeqs, s = input, i = 1;
begin
  Swap:
    while i <= Len(s) \div 2 do
      s := [s EXCEPT ![i] = s[Len(s) - i + 1],
                     ![Len(s) - i + 1] = s[i]];
      i := i + 1;
    end while;
  Check:
    assert s = Reverse(input);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
