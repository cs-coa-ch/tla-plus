---- MODULE Coin ----
\* Lecture 02 -- nondeterminism with `\in` in `variables`:
\* the coin starts as heads OR tails; TLC tries both.
EXTENDS TLC

(*--algorithm coin
variables
  coin \in {"heads", "tails"},
  payer = "nobody";
begin
  Decide:
    if coin = "heads" then
      payer := "Alice";
    else
      payer := "Bob";
    end if;
  Check:
    assert payer /= "nobody";
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
