typedef Share = ({String memberId, String name, int amountUzs});

List<Share> splitUzs(int totalUzs, Map<String, String> members) {
  if (totalUzs <= 0 || members.isEmpty) {
    throw ArgumentError('A split needs a positive amount and at least one roommate.');
  }

  final ids = members.keys.toList()..sort();
  final base = totalUzs ~/ ids.length;
  final remainder = totalUzs % ids.length;

  return [
    for (var i = 0; i < ids.length; i++)
      (
        memberId: ids[i],
        name: members[ids[i]]!,
        amountUzs: base + (i < remainder ? 1 : 0),
      ),
  ];
}