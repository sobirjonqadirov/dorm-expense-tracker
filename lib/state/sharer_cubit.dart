import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/expense_split.dart';

class SharerCubit extends Cubit<Map<String, String>> {
  SharerCubit() : super(const <String, String>{});

  static const _amountMessage = 'Enter a positive whole amount in UZS.';
  static const _selectionMessage = 'Select at least one roommate.';
  static final _digitsOnly = RegExp(r'^[0-9]+$');

  bool isSelected(String id) => state.containsKey(id);

  void toggle(String id, String name) {
    final selected = Map<String, String>.of(state);

    if (selected.containsKey(id)) {
      selected.remove(id);
    } else {
      selected[id] = name;
    }

    emit(Map<String, String>.unmodifiable(selected));
  }

  void selectAll(Map<String, String> members) {
    if (members.isEmpty) {
      return;
    }

    final selected = Map<String, String>.of(state)..addAll(members);
    emit(Map<String, String>.unmodifiable(selected));
  }

  void clear() {
    if (state.isEmpty) {
      return;
    }

    emit(const <String, String>{});
  }

  String? amountError(String? input) {
    return _parseAmount(input) == null ? _amountMessage : null;
  }

  String? selectionError() {
    return state.isEmpty ? _selectionMessage : null;
  }

  List<Share> preview(String input) {
    final amount = _parseAmount(input);
    if (amount == null) {
      throw ArgumentError(_amountMessage);
    }

    return splitUzs(amount, state);
  }

  List<Share>? tryPreview(String? input) {
    final amount = _parseAmount(input);
    if (amount == null || state.isEmpty) {
      return null;
    }

    return splitUzs(amount, state);
  }

  int? _parseAmount(String? input) {
    final text = input?.trim() ?? '';
    if (!_digitsOnly.hasMatch(text)) {
      return null;
    }

    final amount = int.tryParse(text);
    if (amount == null || amount <= 0) {
      return null;
    }

    return amount;
  }
}
