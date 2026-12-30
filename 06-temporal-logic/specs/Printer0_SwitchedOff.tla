---- MODULE Printer0_SwitchedOff ----
\* Lecture 06 -- a printer that waits until somebody switches it on.
\* Nobody ever does, so it waits forever. FAIR does not help:
\* the step PrintPage is never possible.
EXTENDS Integers

(*--fair algorithm print_job
variables
  switch = "off",
  printed = FALSE;
begin
  PrintPage:
    await switch = "on";      \* nobody ever switches it on
    printed := TRUE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EventuallyPrinted == <>printed
====
