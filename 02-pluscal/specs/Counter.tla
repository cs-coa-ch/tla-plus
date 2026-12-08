---- MODULE Counter ----
\* Lecture 02 -- the simplest loop: count from 0 to 3.
EXTENDS Integers

(*--algorithm counter
variables
  count = 0;           \* `=` here: the INITIAL value
begin
  Count:
    while count < 3 do
      count := count + 1;  \* `:=` here: CHANGE the value
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

CountOK == count \in 0..3
====
