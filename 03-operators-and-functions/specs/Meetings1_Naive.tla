---- MODULE Meetings1_Naive ----
\* Lecture 03 -- is our first Overlap formula right for ALL meetings?
\* We compare it with the "obviously correct" definition via hours.
EXTENDS Integers, TLC

\* First attempt (from the logic section): "m2 starts while m1 runs".
Overlap(m1, m2) == m1.from <= m2.from /\ m2.from < m1.until

\* Reference definition: they share at least one hour.
Hours(m) == m.from .. (m.until - 1)
OverlapByHours(m1, m2) == Hours(m1) \intersect Hours(m2) # {}

\* Every meeting between 8:00 and 12:00 (full hours).
AllMeetings == {m \in [from : 8..12, until : 8..12] : m.from < m.until}

(*--algorithm meetings
variables
  a \in AllMeetings,          \* TLC tries every pair (a, b)
  b \in AllMeetings;
begin
  Check:
    assert Overlap(a, b) <=> OverlapByHours(a, b);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
