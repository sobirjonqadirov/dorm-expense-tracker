import 'package:dorm_expense_tracker/state/purchase_cubit.dart';
import 'package:dorm_expense_tracker/ui/purchase_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'requires both fields before returning a purchase to the caller',
    (tester) async {
      PurchaseDetails? result;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await Navigator.push<PurchaseDetails>(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PurchaseDetailsScreen(members: {'a': 'Ali'}),
                    ),
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Use details'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a purchase title.'), findsOneWidget);
      expect(find.text('Choose who paid.'), findsOneWidget);
      expect(result, isNull);

      await tester.enterText(find.byType(TextFormField), ' Bread ');
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ali').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Use details'));
      await tester.pumpAndSettle();
      expect(result, (
        title: 'Bread',
        payerId: 'a',
        method: PaymentMethod.cash,
      ));
      expect(find.text('Open'), findsOneWidget);
    },
  );
}
