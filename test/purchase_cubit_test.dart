import 'package:dorm_expense_tracker/state/purchase_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a blank title and a missing payer have separate errors', () {
    final cubit = PurchaseCubit();
    addTearDown(cubit.close);
    cubit.editTitle('   ');
    expect(cubit.state.titleError, 'Enter a purchase title.');
    expect(cubit.state.payerError, 'Choose who paid.');
    cubit.selectPayer('b');
    cubit.editTitle('Milk');
    expect(cubit.state.titleError, isNull);
    expect(cubit.state.payerError, isNull);
    expect(cubit.state.payerId, 'b');
  });
}
