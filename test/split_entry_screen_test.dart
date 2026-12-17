import 'package:dorm_expense_tracker/models/expense_split.dart';
import 'package:dorm_expense_tracker/state/sharer_cubit.dart';
import 'package:dorm_expense_tracker/ui/split_entry_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Widget formApp() {
  return MaterialApp(
    home: BlocProvider(
      create: (_) => SharerCubit(),
      child: const SplitEntryScreen(members: {'a': 'Ali', 'b': 'Bek'}),
    ),
    routes: {
      '/split-preview': (context) {
        final shares =
            ModalRoute.of(context)!.settings.arguments! as List<Share>;
        return Scaffold(
          appBar: AppBar(title: const Text('Preview')),
          body: Text(shares.map((s) => '${s.name} ${s.amountUzs}').join(', ')),
        );
      },
    },
  );
}

void main() {
  testWidgets(
    'passes rounded shares, preserves the draft and recalculates after edits',
    (tester) async {
      await tester.pumpWidget(formApp());
      await tester.enterText(find.byType(TextFormField), '101');
      await tester.tap(find.text('Bek'));
      await tester.tap(find.text('Ali'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Preview split'));
      await tester.pumpAndSettle();
      expect(find.text('Ali 51, Bek 50'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('101'), findsOneWidget);
      expect(
        tester.widget<FilterChip>(find.byKey(const ValueKey('a'))).selected,
        isTrue,
      );
      expect(
        tester.widget<FilterChip>(find.byKey(const ValueKey('b'))).selected,
        isTrue,
      );
      await tester.tap(find.text('Bek'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Preview split'));
      await tester.pumpAndSettle();
      expect(find.text('Ali 101'), findsOneWidget);
    },
  );

  testWidgets('requires a selection and a valid whole amount', (tester) async {
    await tester.pumpWidget(formApp());
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    await tester.tap(find.text('Ali'));
    await tester.enterText(find.byType(TextFormField), '12.5');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preview split'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a positive whole amount in UZS.'), findsOneWidget);
    expect(find.text('Split a purchase'), findsOneWidget);
  });

  testWidgets(
    'clearing the amount keeps the roommates and blocks a blank preview',
    (tester) async {
      await tester.pumpWidget(formApp());
      final field = find.byType(TextFormField);
      final clear = find.byTooltip('Clear amount');
      expect(clear, findsNothing);
      await tester.tap(find.text('Ali'));
      await tester.enterText(field, '101');
      await tester.pumpAndSettle();
      await tester.tap(clear);
      await tester.pumpAndSettle();

      expect(clear, findsNothing);
      expect(
        tester.widget<EditableText>(find.byType(EditableText)).controller.text,
        isEmpty,
      );
      expect(
        tester.widget<FilterChip>(find.byKey(const ValueKey('a'))).selected,
        isTrue,
      );
      await tester.tap(find.text('Preview split'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a positive whole amount in UZS.'),
        findsOneWidget,
      );

      await tester.enterText(field, '7500');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Preview split'));
      await tester.pumpAndSettle();
      expect(find.text('Ali 7500'), findsOneWidget);
    },
  );
}
