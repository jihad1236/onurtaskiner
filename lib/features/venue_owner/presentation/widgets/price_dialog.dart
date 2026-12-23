import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_strings.dart';

/// Asks for a whole-dollar price, or returns `null` when cancelled.
Future<int?> askPrice(BuildContext context, {int? current}) => showDialog<int>(
  context: context,
  builder: (context) => _PriceDialog(current: current),
);

class _PriceDialog extends StatefulWidget {
  const _PriceDialog({this.current});

  final int? current;

  @override
  State<_PriceDialog> createState() => _PriceDialogState();
}

class _PriceDialogState extends State<_PriceDialog> {
  late final _price = TextEditingController(
    text: widget.current?.toString() ?? '',
  );

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, int.tryParse(_price.text));

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.setPrice),
      content: TextField(
        controller: _price,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(8),
        ],
        decoration: const InputDecoration(
          labelText: AppStrings.priceLabel,
          prefixText: r'$',
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        TextButton(onPressed: _save, child: const Text(AppStrings.save)),
      ],
    );
  }
}
