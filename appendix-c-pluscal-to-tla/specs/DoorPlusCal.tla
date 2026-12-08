---- MODULE DoorPlusCal ----
\* Appendix C -- the same door in PlusCal, for comparison.

(*--algorithm door
variables open = FALSE, locked = FALSE;
begin
  Loop:
    while TRUE do
      either      \* open
        await ~open /\ ~locked; open := TRUE;
      or          \* close
        await open; open := FALSE;
      or          \* lock
        await ~open /\ ~locked; locked := TRUE;
      or          \* unlock
        await locked; locked := FALSE;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK             == open \in BOOLEAN /\ locked \in BOOLEAN
NeverOpenAndLocked == ~(open /\ locked)
====
