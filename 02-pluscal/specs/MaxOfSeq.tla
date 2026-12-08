---- MODULE MaxOfSeq ----
\* Lecture 02 -- a while loop over a sequence: find the biggest number.
EXTENDS Integers, Sequences, TLC

(*--algorithm max_of_seq
variables
  seq = <<3, 7, 2>>,
  i = 1,               \* sequences start at index 1!
  biggest = 0;
begin
  Loop:
    while i <= Len(seq) do
      if seq[i] > biggest then
        biggest := seq[i];
      end if;
      i := i + 1;
    end while;
  Check:
    assert biggest = 7;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
