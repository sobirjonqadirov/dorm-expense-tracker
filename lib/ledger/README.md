# Room balances

- `room_ledger.dart` converts the shares from `lib/models/expense_split.dart` to debts, offsets opposite purchases between the same two people, and records repayments.

Call recordPurchase once per confirmed purchase. Positive balanceOf values mean a member
is owed money. Negative values mean the member owes money. A settlement reduces only
the selected pair's debt. This in-memory calculation is covered by
`test/room_ledger_test.dart` and can supply the balances screen.
