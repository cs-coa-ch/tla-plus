---- MODULE Robot1_ShortSignal ----
\* Lecture 11 -- the robot switches its signal on and off again.
\* TLC: the robot does not wait, and grabs into the air.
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
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
