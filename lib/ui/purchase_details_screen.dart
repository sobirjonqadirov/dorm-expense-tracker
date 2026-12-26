import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/purchase_cubit.dart';
import 'purchase_fields.dart';

class PurchaseDetailsScreen extends StatelessWidget {
  const PurchaseDetailsScreen({super.key, required this.members, this.initial});

  final Map<String, String> members;
  final PurchaseDetails? initial;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PurchaseCubit(initial: initial),
      child: Scaffold(
        appBar: AppBar(title: const Text('Purchase details')),
        body: SafeArea(
          child: Form(
            autovalidateMode: AutovalidateMode.onUnfocus,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                PurchaseFields(members: members),
                const SizedBox(height: 24),
                Builder(
                  builder: (formContext) => FilledButton(
                    onPressed: () {
                      if (!Form.of(formContext).validate()) return;
                      final details = formContext
                          .read<PurchaseCubit>()
                          .complete(members);
                      if (details != null) Navigator.pop(formContext, details);
                    },
                    child: const Text('Use details'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
