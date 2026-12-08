---- MODULE Logic1 ----
\* Lecture 03 -- logic: /\ (and), \/ (or), ~ (not), => (implies), <=> (iff).
EXTENDS Integers, TLC

\* Office door: admins always, others with a badge on weekdays.
CanEnter(admin, badge, weekend) ==
  admin \/ (badge /\ ~weekend)

\* The same, written as a bullet list.
CanEnter2(admin, badge, weekend) ==
  \/ admin
  \/ /\ badge
     /\ ~weekend

\* Business rule: "if an order is paid, it has an invoice".
InvoiceRule(paid, hasInvoice) == paid => hasInvoice

\* First attempt: "m2 starts while m1 is running".
\* (Looks fine on our two examples ... we come back to it later.)
Overlap(m1, m2) == m1.from <= m2.from /\ m2.from < m1.until

(*--algorithm playground
begin
  Check:
    assert CanEnter(TRUE, FALSE, TRUE) = TRUE;
    assert CanEnter(FALSE, TRUE, FALSE) = TRUE;
    assert CanEnter(FALSE, TRUE, TRUE) = FALSE;
    assert \A a, b, w \in BOOLEAN : CanEnter(a, b, w) = CanEnter2(a, b, w);
    assert InvoiceRule(TRUE, TRUE) = TRUE;
    assert InvoiceRule(TRUE, FALSE) = FALSE;   \* the only way to break it
    assert InvoiceRule(FALSE, FALSE) = TRUE;   \* not paid: rule not broken
    assert InvoiceRule(FALSE, TRUE) = TRUE;
    assert (TRUE <=> FALSE) = FALSE;
    assert Overlap([from |-> 9, until |-> 11], [from |-> 10, until |-> 12]) = TRUE;
    assert Overlap([from |-> 9, until |-> 10], [from |-> 10, until |-> 11]) = FALSE;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION
====
