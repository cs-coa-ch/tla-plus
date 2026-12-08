---- MODULE Kettle1_NoWait ----
\* Lecture 05 -- a kettle and a person who wants tea.
\* The person does NOT wait for the kettle: tea with cold water!
EXTENDS Integers

(*--algorithm tea_time
variables
  boiled = FALSE,
  tea = "none";

process kettle = "kettle"
begin
  Boil:
    boiled := TRUE;
end process;

process person = "person"
begin
  Pour:
    tea := "ready";
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Tea is only ever made with boiled water.
HotTea == tea = "ready" => boiled
====
