import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../domain/entities/accent_color.dart';
import '../providers/accent_color_provider.dart';
import '../widgets/colour_swatch_tile.dart';

/// "Pick a color!": the choice applies to the whole app once saved.
class ColourPickerScreen extends ConsumerStatefulWidget {
  const ColourPickerScreen({
    required this.current,
    required this.onDone,
    this.bottomNavigationBar,
    super.key,
  });

  /// The colour in use, which may be a default rather than a saved choice.
  final AccentColor current;
  final VoidCallback onDone;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<ColourPickerScreen> createState() => _ColourPickerScreenState();
}

class _ColourPickerScreenState extends ConsumerState<ColourPickerScreen> {
  late AccentColor _selected = widget.current;

  Future<void> _save() async {
    await ref.read(chosenAccentProvider.notifier).choose(_selected);
    if (mounted) widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.pickColour, onBack: widget.onDone),
      bottomNavigationBar: widget.bottomNavigationBar,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.r),
          children: [
            GridView.count(
              crossAxisCount: 5,
              mainAxisSpacing: 16.r,
              crossAxisSpacing: 16.r,
              childAspectRatio: 0.9,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final accent in AccentColor.values)
                  ColourSwatchTile(
                    accent: accent,
                    isSelected: accent == _selected,
                    onTap: () => setState(() => _selected = accent),
                  ),
              ],
            ),
            SizedBox(height: 24.h),
            AppButton(label: AppStrings.saveProfileLabel, onPressed: _save),
          ],
        ),
      ),
    );
  }
}
