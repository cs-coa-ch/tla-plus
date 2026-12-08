---- MODULE Kettle2_Await ----
\* Lecture 05 -- a kettle and a person who wants tea.
\* The person waits with `await` until the water has boiled.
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
  WaitBoil:
    await boiled;           \* blocked until the kettle has boiled
  Pour:
    tea := "ready";
end process;

end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

\* Tea is only ever made with boiled water.
HotTea == tea = "ready" => boiled
====
