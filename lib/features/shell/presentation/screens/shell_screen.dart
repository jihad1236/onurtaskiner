import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/shell_tab.dart';
import '../providers/shell_tab_provider.dart';
import '../widgets/shell_nav_bar.dart';

class ShellScreen extends ConsumerWidget {
  const ShellScreen({required this.screenFor, super.key});

  /// Passed in so the shell does not depend on another feature.
  final Widget Function(ShellTab) screenFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(shellTabProvider);

    return Scaffold(
      body: IndexedStack(
        index: selected.index,
        children: [for (final tab in ShellTab.values) screenFor(tab)],
      ),
      bottomNavigationBar: ShellNavBar(
        selected: selected,
        onSelected: ref.read(shellTabProvider.notifier).select,
      ),
    );
  }
}
