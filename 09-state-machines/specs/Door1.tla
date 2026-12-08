---- MODULE Door1 ----
\* Lecture 09 -- a door drawn as a state machine and translated mechanically.
\* States:       "open", "closed", "locked"
\* Transitions:  open   (closed -> open)
\*               close  (open   -> closed)
\*               lock   (closed -> locked)
\*               unlock (locked -> closed)

(*--algorithm door_machine
variables
  door = "closed";          \* the start state
begin
  Loop:
    while TRUE do
      either   await door = "closed";  door := "open";     \* open
      or       await door = "open";    door := "closed";   \* close
      or       await door = "closed";  door := "locked";   \* lock
      or       await door = "locked";  door := "closed";   \* unlock
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK == door \in {"open", "closed", "locked"}
====
