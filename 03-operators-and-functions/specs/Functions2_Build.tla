---- MODULE Functions2_Build ----
\* Lecture 03 -- building a function piece by piece with :> and @@
\* (both come from the module TLC).
EXTENDS Integers, TLC

Ages == "alice" :> 31 @@ "bob" :> 27

(*--algorithm playground
begin
  Check:
    assert ("alice" :> 31) = [x \in {"alice"} |-> 31];
    assert Ages = [alice |-> 31, bob |-> 27];
    assert DOMAIN Ages = {"alice", "bob"};
    assert Ages["bob"] = 27;
    \* add a new key; EXCEPT cannot do that
    assert DOMAIN (Ages @@ "carol" :> 45) = {"alice", "bob", "carol"};
    assert [Ages EXCEPT !["carol"] = 45] = Ages;
    \* same key on both sides: the LEFT one wins
    assert ("bob" :> 28 @@ Ages)["bob"] = 28;
    assert (Ages @@ "bob" :> 28)["bob"] = 27;
    \* the empty function is written <<>>
    assert (<<>> @@ "alice" :> 31) = ("alice" :> 31);
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
