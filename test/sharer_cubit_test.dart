import 'package:dorm_expense_tracker/state/sharer_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SharerCubit cubit;

  setUp(() {
    cubit = SharerCubit();
  });

  tearDown(() => cubit.close());

  test('selects roommates and removes one when tapped again', () {
    expect(cubit.state, isEmpty);

    cubit.toggle('a', 'Ali');
    cubit.toggle('b', 'Bek');
    expect(cubit.state, {'a': 'Ali', 'b': 'Bek'});

    cubit.toggle('a', 'Ali');
    expect(cubit.state, {'b': 'Bek'});
  });

  test('accepts positive whole UZS and reports invalid amounts', () {
    expect(cubit.amountError('120000'), isNull);
    expect(cubit.amountError(' 120000 '), isNull);

    for (final input in <String?>[null, '', '  ', '0', '-5', '12.5', 'abc']) {
      expect(
        cubit.amountError(input),
        'Enter a positive whole amount in UZS.',
        reason: 'Input "$input" should produce a validation message.',
      );
    }

    cubit.toggle('a', 'Ali');
    expect(() => cubit.preview('12.5'), throwsArgumentError);
  });

  test('previews 101 UZS in stable member order', () {
    cubit.toggle('b', 'Bek');
    cubit.toggle('a', 'Ali');

    expect(cubit.preview('101'), [
      (memberId: 'a', name: 'Ali', amountUzs: 51),
      (memberId: 'b', name: 'Bek', amountUzs: 50),
    ]);
  });

  test('rejects a preview when no roommates are selected', () {
    expect(() => cubit.preview('101'), throwsArgumentError);
  });

  test('checks, bulk-selects, and clears roommates', () {
    expect(cubit.isSelected('a'), isFalse);

    cubit.selectAll({'a': 'Ali', 'b': 'Bek'});
    expect(cubit.isSelected('a'), isTrue);
    expect(cubit.isSelected('b'), isTrue);
    expect(cubit.state, {'a': 'Ali', 'b': 'Bek'});

    cubit.selectAll({});
    expect(cubit.state, {'a': 'Ali', 'b': 'Bek'});

    cubit.clear();
    expect(cubit.state, isEmpty);
    expect(cubit.isSelected('a'), isFalse);

    cubit.clear();
    expect(cubit.state, isEmpty);
  });

  test('reports selection errors and builds safe previews with tryPreview', () {
    expect(cubit.selectionError(), 'Select at least one roommate.');
    expect(cubit.tryPreview('101'), isNull);

    cubit.toggle('b', 'Bek');
    cubit.toggle('a', 'Ali');

    expect(cubit.selectionError(), isNull);
    expect(cubit.tryPreview(''), isNull);
    expect(cubit.tryPreview('12.5'), isNull);
    expect(cubit.tryPreview('101'), [
      (memberId: 'a', name: 'Ali', amountUzs: 51),
      (memberId: 'b', name: 'Bek', amountUzs: 50),
    ]);
  });
}
