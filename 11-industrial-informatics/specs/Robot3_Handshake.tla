---- MODULE Robot3_Handshake ----
\* Lecture 11 -- the handshake: every signal stays on until the other side
\* has answered.
EXTENDS TLC

(*--algorithm handover
variables ready = FALSE, taken = FALSE, place = "empty";

fair process conveyor = "conveyor"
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
  WaitNotTaken:
      await ~taken;
    end while;
end process;

fair process robot = "robot"
begin
  Grab:
    while TRUE do
      await ready;
      assert place = "part";
      place := "empty";
  SayTaken:
      taken := TRUE;
  WaitNotReady:
      await ~ready;
      taken := FALSE;
    end while;
end process;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EveryPartIsTaken == place = "part" ~> place = "empty"
NewPartsArrive   == place = "empty" ~> place = "part"
====
