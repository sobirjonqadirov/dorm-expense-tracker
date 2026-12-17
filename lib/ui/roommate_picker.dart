import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/sharer_cubit.dart';

class RoommatePicker extends StatelessWidget {
  const RoommatePicker({super.key, required this.members});

  final Map<String, String> members;

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<SharerCubit>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Who shares this purchase?',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 6,
          children: [
            for (final member in members.entries)
              FilterChip(
                key: ValueKey(member.key),
                label: Text(member.value),
                selected: selected.containsKey(member.key),
                onSelected: (_) => context.read<SharerCubit>().toggle(
                  member.key,
                  member.value,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          selected.isEmpty
              ? 'Choose at least one roommate.'
              : '${selected.length} selected',
        ),
      ],
    );
  }
}
