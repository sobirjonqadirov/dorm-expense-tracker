import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/sharer_cubit.dart';
import 'roommate_picker.dart';
import 'uzs_amount_field.dart';

class SplitEntryScreen extends StatefulWidget {
  const SplitEntryScreen({super.key, required this.members});

  final Map<String, String> members;

  @override
  State<SplitEntryScreen> createState() => _SplitEntryScreenState();
}

class _SplitEntryScreenState extends State<SplitEntryScreen> {
  final formKey = GlobalKey<FormState>();
  final amount = TextEditingController();

  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  void showPreview() {
    if (!formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final shares = context.read<SharerCubit>().preview(amount.text);
    Navigator.pushNamed(context, '/split-preview', arguments: shares);
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = context.watch<SharerCubit>().state.isNotEmpty;
    return Scaffold(
      appBar: AppBar(title: const Text('Split a purchase')),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Sample room',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              UzsAmountField(controller: amount),
              const SizedBox(height: 24),
              RoommatePicker(members: widget.members),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: hasSelection ? showPreview : null,
                child: const Text('Preview split'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
