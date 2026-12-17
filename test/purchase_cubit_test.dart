import 'package:dorm_expense_tracker/state/purchase_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a card payment keeps its title and payer and can be reopened', () {
    final cubit = PurchaseCubit();
    addTearDown(cubit.close);
    expect(cubit.state.method, PaymentMethod.cash);
    cubit.editTitle(' Milk ');
    cubit.selectPayer('b');
    cubit.selectMethod(PaymentMethod.card);
    final result = cubit.complete({'a': 'Ali', 'b': 'Bek'});
    expect(result, (title: 'Milk', payerId: 'b', method: PaymentMethod.card));
    final reopened = PurchaseCubit(initial: result);
    addTearDown(reopened.close);
    expect(reopened.complete({'b': 'Bek'}), result);
    expect(reopened.complete({'a': 'Ali'}), isNull);
  });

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
