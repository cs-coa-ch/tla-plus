---- MODULE Quantifiers1 ----
\* Lecture 03 -- \A ("for all", like Python's all) and
\*               \E ("exists",  like Python's any).
EXTENDS Integers, Sequences, TLC

AllPositive(S) == \A x \in S : x > 0
HasNegative(S) == \E x \in S : x < 0

\* Each element is <= the next one.
IsSorted(s) == \A i \in 1..(Len(s) - 1) : s[i] <= s[i + 1]

\* n has no divisor between 2 and n-1.
IsPrime(n) == n > 1 /\ \A d \in 2..(n - 1) : n % d # 0

Users == << [name |-> "Ann", email |-> "ann@shop.ch"],
            [name |-> "Ben", email |-> "ben@shop.ch"],
            [name |-> "Bea", email |-> "ben@shop.ch"] >>

\* Two different positions never have the same e-mail.
UniqueEmails(us) ==
  \A i, j \in 1..Len(us) : i # j => us[i].email # us[j].email

(*--algorithm playground
begin
  Check:
    assert AllPositive({1, 2, 3}) = TRUE;
    assert AllPositive({1, -2}) = FALSE;
    assert HasNegative({1, -2}) = TRUE;
    assert AllPositive({}) = TRUE;      \* nothing to check: TRUE
    assert HasNegative({}) = FALSE;     \* nothing found: FALSE
    assert (~\A x \in {1, -2} : x > 0) <=> (\E x \in {1, -2} : ~(x > 0));
    assert IsSorted(<<1, 2, 2, 5>>) = TRUE;
    assert IsSorted(<<3, 1, 2>>) = FALSE;
    assert IsSorted(<<>>) = TRUE;
    assert IsPrime(2) /\ IsPrime(13);
    assert IsPrime(1) = FALSE /\ IsPrime(15) = FALSE;
    assert UniqueEmails(Users) = FALSE;
    assert UniqueEmails(<<Users[1], Users[2]>>) = TRUE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
