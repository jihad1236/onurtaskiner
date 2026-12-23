import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/owner_tab.dart';
import '../providers/owner_tab_provider.dart';
import '../widgets/shell_nav_bar.dart';

class OwnerShellScreen extends ConsumerWidget {
  const OwnerShellScreen({required this.screenFor, super.key});

  /// Passed in so the shell does not depend on another feature.
  final Widget Function(OwnerTab) screenFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(ownerTabProvider);

    return Scaffold(
      body: IndexedStack(
        index: selected.index,
        children: [for (final tab in OwnerTab.values) screenFor(tab)],
      ),
      bottomNavigationBar: ShellNavBar<OwnerTab>(
        tabs: OwnerTab.values,
        selected: selected,
        onSelected: ref.read(ownerTabProvider.notifier).select,
      ),
    );
  }
}
