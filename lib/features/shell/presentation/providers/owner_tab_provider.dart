import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/owner_tab.dart';

final ownerTabProvider = NotifierProvider<OwnerTabNotifier, OwnerTab>(
  OwnerTabNotifier.new,
);

class OwnerTabNotifier extends Notifier<OwnerTab> {
  @override
  OwnerTab build() => OwnerTab.overview;

  void select(OwnerTab tab) => state = tab;
}
