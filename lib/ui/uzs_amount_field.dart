import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/sharer_cubit.dart';

class UzsAmountField extends StatelessWidget {
  const UzsAmountField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      validator: context.read<SharerCubit>().amountError,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: 'Amount in UZS',
        hintText: '120000',
        suffixText: 'UZS',
        border: const OutlineInputBorder(),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, child) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: 'Clear amount',
              icon: const Icon(Icons.clear),
              onPressed: controller.clear,
            );
          },
        ),
        errorMaxLines: 2,
      ),
    );
  }
}
