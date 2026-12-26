import 'package:dorm_expense_tracker/ledger/room_ledger.dart';
import 'package:dorm_expense_tracker/models/expense_split.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a payer who shared the groceries never owes themself', () {
    final shares = splitUzs(120000, {
      'a': 'Ali',
      'b': 'Bek',
      'c': 'Camila',
      'd': 'Dilnoza',
    });
    final debts = debtsForPurchase('a', shares);
    expect(debts.length, 3);
    expect(debts.map((d) => d.fromId), ['b', 'c', 'd']);
    expect(debts.every((d) => d.toId == 'a' && d.amountUzs == 30000), isTrue);
  });

  test('a payer outside the split is owed the full grocery amount', () {
    final shares = splitUzs(101, {'a': 'Ali', 'b': 'Bek'});
    final debts = debtsForPurchase('c', shares);
    expect(debts.map((d) => d.amountUzs), [51, 50]);
    expect(debts.every((d) => d.toId == 'c'), isTrue);
  });
}
