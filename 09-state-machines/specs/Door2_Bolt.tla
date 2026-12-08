---- MODULE Door2_Bolt ----
\* Lecture 09 -- the same door, closer to the real hardware:
\* the door leaf (open or not) and the bolt (locked or not) are two things.
\* BUG on purpose: "lock" forgets to check that the door is closed.

(*--algorithm door_machine
variables
  isOpen   = FALSE,         \* is the door leaf open?
  isLocked = FALSE;         \* is the bolt out?
begin
  Loop:
    while TRUE do
      either   await ~isOpen /\ ~isLocked; isOpen := TRUE;     \* open
      or       await isOpen;              isOpen := FALSE;    \* close
      or       await ~isLocked;           isLocked := TRUE;   \* lock  BUG!
      or       await isLocked;            isLocked := FALSE;  \* unlock
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == isOpen \in BOOLEAN /\ isLocked \in BOOLEAN

\* "A locked door is closed" -- the bolt never sticks out of an open door.
LockedMeansClosed == isLocked => ~isOpen
====
