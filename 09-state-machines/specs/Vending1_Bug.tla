---- MODULE Vending1_Bug ----
\* Lecture 09 -- a drinks vending machine as a state machine with data.
\* A drink costs Price coins. The machine accepts up to MaxCredit coins.
\* BUG on purpose: "buy" throws away the change.
EXTENDS Integers

CONSTANTS Price, MaxCredit, Money, Stock

(*--algorithm vending
variables
  wallet  = Money,    \* coins in the customer's pocket
  credit  = 0,        \* coins inserted but not used yet
  cashbox = 0,        \* coins the machine has earned
  stock   = Stock,    \* drinks inside the machine
  drinks  = 0;        \* drinks the customer has got
begin
  Loop:
    while TRUE do
      either   \* coin: insert one coin
        await wallet > 0 /\ credit < MaxCredit;
        wallet := wallet - 1;  credit := credit + 1;
      or       \* buy: enough credit and a drink left
        await credit >= Price /\ stock > 0;
        cashbox := cashbox + Price;  credit := 0;   \* BUG: the change is lost
        stock := stock - 1;  drinks := drinks + 1;
      or       \* refund: give back the whole credit
        await credit > 0;
        wallet := wallet + credit;  credit := 0;
      end either;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION
\* END TRANSLATION

TypeOK ==
  /\ wallet \in 0..Money
  /\ credit \in 0..MaxCredit
  /\ stock \in 0..Stock

\* No coin ever appears or disappears.
MoneyIsConserved == wallet + credit + cashbox = Money

\* The machine kept exactly the price of what it handed out.
PaidForEveryDrink == cashbox = Price * drinks
====
