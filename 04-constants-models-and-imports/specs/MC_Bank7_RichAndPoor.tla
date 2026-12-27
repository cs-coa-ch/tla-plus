---- MODULE MC_Bank7_RichAndPoor ----
\* Lecture 04 -- one model of Bank7_Start: alice is rich, bob has nothing.
EXTENDS Bank7_Start

MCUsers == {"alice", "bob"}
MCStart == [alice |-> 5, bob |-> 0]
====
