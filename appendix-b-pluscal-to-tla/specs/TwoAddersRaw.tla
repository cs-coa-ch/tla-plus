---- MODULE TwoAddersRaw ----
\* Appendix B -- TwoAdders written directly in TLA+.
\* This is what the PlusCal translator generates for TwoAdders.tla
\* (lightly formatted, comments added). No PlusCal here.
EXTENDS Integers

VARIABLES counter, pc, tmp

vars == << counter, pc, tmp >>

ProcSet == {1, 2}

Init == /\ counter = 0
        /\ tmp = [self \in {1, 2} |-> 0]           \* one tmp per process
        /\ pc = [self \in ProcSet |-> "Read"]      \* one pc per process

Read(self) == /\ pc[self] = "Read"
              /\ tmp' = [tmp EXCEPT ![self] = counter]
              /\ pc' = [pc EXCEPT ![self] = "Write"]
              /\ UNCHANGED counter

Write(self) == /\ pc[self] = "Write"
               /\ counter' = tmp[self] + 1
               /\ pc' = [pc EXCEPT ![self] = "Done"]
               /\ UNCHANGED tmp

adder(self) == Read(self) \/ Write(self)

Terminating == /\ \A self \in ProcSet : pc[self] = "Done"
               /\ UNCHANGED vars

Next == (\E self \in {1, 2} : adder(self))
        \/ Terminating

Spec == /\ Init /\ [][Next]_vars
        /\ \A self \in {1, 2} : WF_vars(adder(self))   \* from "fair process"

Termination == <>(\A self \in ProcSet : pc[self] = "Done")

TypeOK == counter \in 0..2
====
