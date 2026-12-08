---- MODULE EvalSequences ----
\* Lecture 02 -- "evaluate this expression": sequences and tuples.
\* Every assert below is TRUE, so TLC reports no error.
EXTENDS Integers, Sequences, TLC

(*--algorithm eval_sequences
variables
  letters = <<"a", "b", "c">>,
  person = <<"Alice", 42>>;      \* a tuple: values of different kinds
begin
  Eval:
    assert letters[1] = "a";      \* indexing starts at 1 (!)
    assert letters[3] = "c";
    assert Len(letters) = 3;
    assert Len(<<>>) = 0;         \* the empty sequence
    assert Append(letters, "d") = <<"a", "b", "c", "d">>;
    assert letters = <<"a", "b", "c">>;   \* Append did NOT change letters
    assert Head(letters) = "a";
    assert Tail(letters) = <<"b", "c">>;
    assert <<1, 2>> \o <<3, 4>> = <<1, 2, 3, 4>>;   \* concatenation
    assert <<1, 2>> /= <<2, 1>>;  \* order matters
    assert <<1, 1>> /= <<1>>;     \* duplicates matter
    assert person[2] = 42;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
