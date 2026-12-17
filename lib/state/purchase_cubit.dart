import 'package:flutter_bloc/flutter_bloc.dart';

enum PaymentMethod { cash, card }

typedef PurchaseDetails = ({
  String title,
  String payerId,
  PaymentMethod method,
});

class PurchaseDraft {
  const PurchaseDraft({
    this.title = '',
    this.payerId,
    this.method = PaymentMethod.cash,
  });

  final String title;
  final String? payerId;
  final PaymentMethod method;

  String? get titleError =>
      title.trim().isEmpty ? 'Enter a purchase title.' : null;
  String? get payerError => payerId == null ? 'Choose who paid.' : null;

  PurchaseDraft copyWith({
    String? title,
    String? payerId,
    PaymentMethod? method,
  }) {
    return PurchaseDraft(
      title: title ?? this.title,
      payerId: payerId ?? this.payerId,
      method: method ?? this.method,
    );
  }
}

class PurchaseCubit extends Cubit<PurchaseDraft> {
  PurchaseCubit({PurchaseDetails? initial})
    : super(
        initial == null
            ? const PurchaseDraft()
            : PurchaseDraft(
                title: initial.title,
                payerId: initial.payerId,
                method: initial.method,
              ),
      );

  void editTitle(String title) => emit(state.copyWith(title: title));

  void selectPayer(String id) => emit(state.copyWith(payerId: id));

  void selectMethod(PaymentMethod method) =>
      emit(state.copyWith(method: method));

  PurchaseDetails? complete(Map<String, String> members) {
    final id = state.payerId;
    if (state.titleError != null || id == null || !members.containsKey(id)) {
      return null;
    }
    return (title: state.title.trim(), payerId: id, method: state.method);
  }
}
