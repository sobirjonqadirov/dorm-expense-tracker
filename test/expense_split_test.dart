import 'package:dorm_expense_tracker/models/expense_split.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('splits the presentation example into four equal shares', () {
    final shares = splitUzs(120000, {
      'a': 'Ali', 'b': 'Bek', 'c': 'Camila', 'd': 'Dilnoza',
    });

    expect(shares.map((s) => s.amountUzs), [30000, 30000, 30000, 30000]);
  });

  test('assigns every som in stable member order', () {
    final shares = splitUzs(100001, {'c': 'Camila', 'a': 'Ali', 'b': 'Bek'});

    expect(shares.map((s) => s.memberId), ['a', 'b', 'c']);
    expect(shares.map((s) => s.amountUzs), [33334, 33334, 33333]);
    expect(shares.fold<int>(0, (sum, s) => sum + s.amountUzs), 100001);
  });

  test('rejects a split without roommates', () {
    expect(() => splitUzs(100, {}), throwsArgumentError);
  });
}