import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Not stored yet: it resets when the app restarts.
final notificationsEnabledProvider =
    NotifierProvider<NotificationPreference, bool>(NotificationPreference.new);

class NotificationPreference extends Notifier<bool> {
  @override
  bool build() => true;

  void set({required bool enabled}) => state = enabled;
}
