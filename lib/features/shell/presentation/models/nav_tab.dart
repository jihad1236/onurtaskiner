import 'package:flutter/widgets.dart';

/// One item of a bottom bar, drawn with [icon] or [symbol].
abstract interface class NavTab {
  String get label;

  /// Asset path of an SVG.
  String? get icon;

  /// For icons the design takes from the Material set.
  IconData? get symbol;
}
