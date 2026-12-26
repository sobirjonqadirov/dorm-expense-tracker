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

class RoomLedger {
  final _owed = <(String, String), int>{};

  int outstanding(String fromId, String toId) => _owed[(fromId, toId)] ?? 0;

  List<Debt> get debts => [
    for (final entry in _owed.entries)
      (fromId: entry.key.$1, toId: entry.key.$2, amountUzs: entry.value),
  ];

  int balanceOf(String id) {
    var net = 0;
    for (final debt in debts) {
      if (debt.toId == id) net += debt.amountUzs;
      if (debt.fromId == id) net -= debt.amountUzs;
    }
    return net;
  }

  void settle(String fromId, String toId, int amountUzs) {
    final debt = outstanding(fromId, toId);
    if (amountUzs <= 0 || amountUzs > debt) {
      throw ArgumentError(
        'Payment must be positive and at most the outstanding debt.',
      );
    }
    if (amountUzs == debt) {
      _owed.remove((fromId, toId));
    } else {
      _owed[(fromId, toId)] = debt - amountUzs;
    }
  }

  void recordPurchase(String payerId, List<Share> shares) {
    final debts = debtsForPurchase(payerId, shares);
    for (final debt in debts) {
      final from = debt.fromId;
      final to = debt.toId;
      final net =
          outstanding(from, to) + debt.amountUzs - outstanding(to, from);
      _owed.remove((from, to));
      _owed.remove((to, from));
      if (net > 0) _owed[(from, to)] = net;
      if (net < 0) _owed[(to, from)] = -net;
    }
  }
}
