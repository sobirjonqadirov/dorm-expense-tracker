import 'package:dorm_expense_tracker/state/sharer_cubit.dart';
import 'package:dorm_expense_tracker/ui/roommate_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('roommates with matching names can be selected independently', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider(
            create: (_) => SharerCubit(),
            child: const RoommatePicker(members: {'a': 'Ali', 'b': 'Ali'}),
          ),
        ),
      ),
    );
    final first = find.byKey(const ValueKey('a'));
    final second = find.byKey(const ValueKey('b'));
    await tester.tap(second);
    await tester.pumpAndSettle();
    expect(tester.widget<FilterChip>(first).selected, isFalse);
    expect(tester.widget<FilterChip>(second).selected, isTrue);
    expect(find.text('1 selected'), findsOneWidget);
    await tester.tap(second);
    await tester.pumpAndSettle();
    expect(find.text('Choose at least one roommate.'), findsOneWidget);
  });
}
