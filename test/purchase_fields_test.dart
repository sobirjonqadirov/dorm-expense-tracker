import 'package:dorm_expense_tracker/state/purchase_cubit.dart';
import 'package:dorm_expense_tracker/ui/purchase_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('selecting a payer and card preserves the typed title', (
    tester,
  ) async {
    final cubit = PurchaseCubit();
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: const PurchaseFields(members: {'a': 'Ali', 'b': 'Bek'}),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextFormField), 'Rice');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bek').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Card'));
    await tester.pumpAndSettle();
    expect(cubit.state.payerId, 'b');
    expect(cubit.state.method, PaymentMethod.card);
    expect(find.text('Rice'), findsOneWidget);
  });
}
