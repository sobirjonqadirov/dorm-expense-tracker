import 'package:dorm_expense_tracker/state/sharer_cubit.dart';
import 'package:dorm_expense_tracker/ui/uzs_amount_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('clears the validation message when the amount is fixed', (
    tester,
  ) async {
    final amount = TextEditingController();
    addTearDown(amount.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider(
            create: (_) => SharerCubit(),
            child: UzsAmountField(controller: amount),
          ),
        ),
      ),
    );

    final field = find.byType(TextFormField);
    await tester.enterText(field, '12.5');
    await tester.pumpAndSettle();
    expect(find.text('Enter a positive whole amount in UZS.'), findsOneWidget);
    await tester.enterText(field, '120000');
    await tester.pumpAndSettle();
    expect(find.text('Enter a positive whole amount in UZS.'), findsNothing);
    expect(amount.text, '120000');
  });
}
