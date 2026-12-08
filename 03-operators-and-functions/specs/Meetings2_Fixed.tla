---- MODULE Meetings2_Fixed ----
\* Lecture 03 -- fixed: each meeting starts before the other one ends.
EXTENDS Integers, TLC

Overlap(m1, m2) == m1.from < m2.until /\ m2.from < m1.until

Hours(m) == m.from .. (m.until - 1)
OverlapByHours(m1, m2) == Hours(m1) \intersect Hours(m2) # {}

AllMeetings == {m \in [from : 8..12, until : 8..12] : m.from < m.until}

(*--algorithm meetings
variables
  a \in AllMeetings,
  b \in AllMeetings;
begin
  Check:
    assert Overlap(a, b) <=> OverlapByHours(a, b);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
