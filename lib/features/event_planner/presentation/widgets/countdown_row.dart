import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import 'countdown_box.dart';

/// Time left until [target], refreshed every second.
class CountdownRow extends StatefulWidget {
  const CountdownRow({required this.target, super.key});

  final DateTime target;

  @override
  State<CountdownRow> createState() => _CountdownRowState();
}

class _CountdownRowState extends State<CountdownRow> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final difference = widget.target.difference(DateTime.now());
    final left = difference.isNegative ? Duration.zero : difference;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8.w,
      children: [
        CountdownBox(value: left.inDays, label: AppStrings.days),
        CountdownBox(value: left.inHours % 24, label: AppStrings.hours),
        CountdownBox(value: left.inMinutes % 60, label: AppStrings.minutes),
        CountdownBox(value: left.inSeconds % 60, label: AppStrings.seconds),
      ],
    );
  }
}
