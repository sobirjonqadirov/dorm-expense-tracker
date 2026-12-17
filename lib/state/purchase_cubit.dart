import 'package:flutter_bloc/flutter_bloc.dart';

class PurchaseDraft {
  const PurchaseDraft({this.title = '', this.payerId});

  final String title;
  final String? payerId;

  String? get titleError =>
      title.trim().isEmpty ? 'Enter a purchase title.' : null;
  String? get payerError => payerId == null ? 'Choose who paid.' : null;
}

class PurchaseCubit extends Cubit<PurchaseDraft> {
  PurchaseCubit() : super(const PurchaseDraft());

  void editTitle(String title) {
    emit(PurchaseDraft(title: title, payerId: state.payerId));
  }

  void selectPayer(String id) {
    emit(PurchaseDraft(title: state.title, payerId: id));
  }
}
