---- MODULE Robot2_BothWait ----
\* Lecture 11 -- now the robot waits until "ready" is off, but its own
\* signal is still too short. TLC: both wait forever.
EXTENDS TLC

(*--algorithm handover
variables ready = FALSE, taken = FALSE, place = "empty";

process conveyor = "conveyor"
begin
  Bring:
    while TRUE do
      assert place = "empty";
      place := "part";
  SayReady:
      ready := TRUE;
  WaitTaken:
      await taken;
      ready := FALSE;
    end while;
end process;

process robot = "robot"
begin
  Grab:
    while TRUE do
      await ready;
      assert place = "part";
      place := "empty";
  SayTaken:
      taken := TRUE;
  Off:
      taken := FALSE;
  WaitNotReady:
      await ~ready;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
