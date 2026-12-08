---- MODULE Printer1_WeakFair ----
\* Lecture 06 -- a printer that can only print while the power switch is on.
\* Somebody keeps toggling the switch on and off, forever.
\* WEAK fairness is not enough: the printer is enabled only now and then.
EXTENDS Integers

(*--algorithm print_job
variables
  switch = "off",
  printed = FALSE;

fair process toggler = "toggler"
begin
  Toggle:
    while TRUE do
      if switch = "off" then
        switch := "on";
      else
        switch := "off";
      end if;
    end while;
end process;

fair process printer = "printer"
begin
  PrintPage:
    await switch = "on";      \* only possible while the switch is on
    printed := TRUE;
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

EventuallyPrinted == <>printed
====
