import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/purchase_cubit.dart';

class PurchaseFields extends StatelessWidget {
  const PurchaseFields({super.key, required this.members});

  final Map<String, String> members;

  @override
  Widget build(BuildContext context) {
    final draft = context.watch<PurchaseCubit>().state;
    final cubit = context.read<PurchaseCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          initialValue: draft.title,
          decoration: const InputDecoration(
            labelText: 'Purchase title',
            hintText: 'Bread and milk',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.editTitle,
          validator: (_) => cubit.state.titleError,
        ),
        const SizedBox(height: 20),
        DropdownButtonFormField<String>(
          initialValue: members.containsKey(draft.payerId)
              ? draft.payerId
              : null,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Paid by',
            border: OutlineInputBorder(),
          ),
          items: [
            for (final member in members.entries)
              DropdownMenuItem(value: member.key, child: Text(member.value)),
          ],
          onChanged: (value) {
            if (value != null) cubit.selectPayer(value);
          },
          validator: (value) => value == null ? 'Choose who paid.' : null,
        ),
        const SizedBox(height: 20),
        SegmentedButton<PaymentMethod>(
          segments: const [
            ButtonSegment(value: PaymentMethod.cash, label: Text('Cash')),
            ButtonSegment(value: PaymentMethod.card, label: Text('Card')),
          ],
          selected: {draft.method},
          onSelectionChanged: (selection) =>
              cubit.selectMethod(selection.single),
        ),
      ],
    );
  }
}
