import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where the password reset code is sent.
enum ResetChannel { email, phone }

final resetChannelProvider =
    NotifierProvider.autoDispose<ResetChannelNotifier, ResetChannel>(
      ResetChannelNotifier.new,
    );

class ResetChannelNotifier extends Notifier<ResetChannel> {
  @override
  ResetChannel build() => ResetChannel.email;

  void select(ResetChannel channel) => state = channel;
}
