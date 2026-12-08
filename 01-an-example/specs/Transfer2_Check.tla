---- MODULE Transfer2_Check ----
\* Lecture 01, step 2 -- only transfer if Alice has enough money.
EXTENDS Integers, TLC

(*--algorithm transfer
variables
  alice = 5,
  bob = 5,
  amount = 5;
begin
  Transfer:
    if alice >= amount then        \* NEW: enough money?
      alice := alice - amount;
      bob := bob + amount;
    end if;
  Check:
    assert alice >= 0;             \* NEW: no overdraft
    assert alice + bob = 10;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
