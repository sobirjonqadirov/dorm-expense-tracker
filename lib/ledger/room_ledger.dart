import '../models/expense_split.dart';

typedef Debt = ({String fromId, String toId, int amountUzs});

List<Debt> debtsForPurchase(String payerId, List<Share> shares) {
  if (payerId.trim().isEmpty || shares.isEmpty) {
    throw ArgumentError('A purchase needs a payer and at least one share.');
  }
  final seen = <String>{};
  final debts = <Debt>[];
  for (final share in shares) {
    if (share.amountUzs < 0 ||
        share.memberId.trim().isEmpty ||
        !seen.add(share.memberId)) {
      throw ArgumentError(
        'Each share needs a distinct member and a nonnegative amount.',
      );
    }
    if (share.memberId != payerId && share.amountUzs > 0) {
      debts.add((
        fromId: share.memberId,
        toId: payerId,
        amountUzs: share.amountUzs,
      ));
    }
  }
  return debts;
}
