---- MODULE LeftPad ----
\* Lecture 07 -- left-pad: put copies of c in front of s until it has
\* length n. Strings are modelled as sequences of one-letter strings.
EXTENDS Integers, Sequences, TLC

CONSTANTS Chars, N

SeqsUpTo(S, n) == UNION {[1..k -> S] : k \in 0..n}

Max(a, b) == IF a > b THEN a ELSE b

\* WHAT: a postcondition made of three plain-language facts
IsLeftPad(c, n, s, out) ==
  LET pad == Len(out) - Len(s) IN
  /\ Len(out) = Max(n, Len(s))                   \* 1. the right length
  /\ \A i \in 1..pad : out[i] = c                \* 2. starts with c's
  /\ \A i \in 1..Len(s) : out[pad + i] = s[i]    \* 3. ends with s

(*--algorithm leftpad
variables
  c \in Chars,
  n \in 0..N,
  s \in SeqsUpTo(Chars, N),
  out = s;
begin
  Pad:
    while Len(out) < n do
      out := <<c>> \o out;
    end while;
  Check:
    assert IsLeftPad(c, n, s, out);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
