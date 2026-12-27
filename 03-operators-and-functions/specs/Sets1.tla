---- MODULE Sets1 ----
\* Lecture 03 -- sets: operations, SUBSET, UNION, Cardinality,
\* map {f(x) : x \in S} and filter {x \in S : P(x)}.
EXTENDS Integers, Sequences, FiniteSets, TLC

Backend  == {"ann", "ben", "cem"}
Frontend == {"cem", "dia"}

IsPrime(n) == n > 1 /\ \A d \in 2..(n - 1) : n % d # 0

Students == { [name |-> "Ann", grade |-> 5],
              [name |-> "Ben", grade |-> 3],
              [name |-> "Cem", grade |-> 6] }

Users == << [name |-> "Ann", email |-> "ann@shop.ch"],
            [name |-> "Ben", email |-> "ben@shop.ch"],
            [name |-> "Bea", email |-> "ben@shop.ch"] >>

\* Unique e-mails, second version: count the distinct e-mails.
UniqueEmails2(us) ==
  Cardinality({us[i].email : i \in 1..Len(us)}) = Len(us)

\* A meeting [from |-> 9, until |-> 11] uses the hours 9 and 10.
Hours(m) == m.from .. (m.until - 1)
OverlapByHours(m1, m2) == Hours(m1) \intersect Hours(m2) # {}

(*--algorithm playground
begin
  Check:
    assert {1, 2, 2} = {1, 2};                    \* no duplicates, no order
    assert Backend \union Frontend = {"ann", "ben", "cem", "dia"};
    assert Backend \intersect Frontend = {"cem"};
    assert Backend \ Frontend = {"ann", "ben"};
    assert {"ann", "ben"} \subseteq Backend;
    assert "dia" \notin Backend;
    assert Cardinality(Backend) = 3;
    assert SUBSET {"a", "b"} = {{}, {"a"}, {"b"}, {"a", "b"}};
    assert Cardinality(SUBSET Backend) = 8;
    assert UNION {{1, 2}, {2, 3}} = {1, 2, 3};
    \* map
    assert {x * x : x \in 1..4} = {1, 4, 9, 16};
    assert {x % 2 : x \in 1..10} = {0, 1};
    \* filter
    assert {x \in 1..10 : x % 3 = 0} = {3, 6, 9};
    assert {n \in 1..30 : IsPrime(n)} = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29};
    \* filter, then map
    assert {s.name : s \in {t \in Students : t.grade >= 4}} = {"Ann", "Cem"};
    \* practical
    assert UniqueEmails2(Users) = FALSE;
    assert Hours([from |-> 9, until |-> 12]) = {9, 10, 11};
    assert OverlapByHours([from |-> 9, until |-> 11], [from |-> 10, until |-> 12]) = TRUE;
    assert OverlapByHours([from |-> 9, until |-> 10], [from |-> 10, until |-> 11]) = FALSE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
