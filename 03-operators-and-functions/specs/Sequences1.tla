---- MODULE Sequences1 ----
\* Lecture 03 -- a sequence is a function with domain 1..n.
EXTENDS Integers, Sequences, TLC

Range(s)     == {s[i] : i \in DOMAIN s}               \* the set of values
Reverse(s)   == [i \in 1..Len(s) |-> s[Len(s) - i + 1]]
Doubled(s)   == [i \in DOMAIN s |-> 2 * s[i]]
PositionsOf(x, s) == {i \in DOMAIN s : s[i] = x}

(*--algorithm playground
begin
  Check:
    assert DOMAIN <<"a", "b", "c">> = 1..3;
    assert <<10, 20, 30>> = [i \in 1..3 |-> 10 * i];
    assert Range(<<3, 1, 3>>) = {1, 3};
    assert Reverse(<<1, 2, 3>>) = <<3, 2, 1>>;
    assert Doubled(<<1, 2, 3>>) = <<2, 4, 6>>;
    assert PositionsOf(3, <<3, 1, 3>>) = {1, 3};
    assert [<<"a", "b", "c">> EXCEPT ![2] = "x"] = <<"a", "x", "c">>;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
