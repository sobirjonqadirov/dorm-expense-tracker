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
      decoration: const InputDecoration(
        labelText: 'Amount in UZS',
        hintText: '120000',
        suffixText: 'UZS',
        border: OutlineInputBorder(),
        errorMaxLines: 2,
      ),
    );
  }
}
