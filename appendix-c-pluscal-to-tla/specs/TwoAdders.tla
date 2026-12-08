---- MODULE TwoAdders ----
\* Appendix C -- two processes add 1 to a shared counter, in two steps
\* (read, then write). Used to show how process sets are translated.
\* (The lost update from lecture 5 is still possible: counter may end at 1.)
EXTENDS Integers

(*--algorithm two_adders
variables counter = 0;

fair process adder \in {1, 2}
variables tmp = 0;
begin
  Read:
    tmp := counter;
  Write:
    counter := tmp + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == counter \in 0..2
====
