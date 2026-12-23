import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/outline_pill_button.dart';
import '../../domain/entities/task_draft.dart';
import '../providers/tasks_controller.dart';
import '../widgets/task_draft_fields.dart';

/// Names an event and adds its tasks.
class NewChecklistScreen extends ConsumerStatefulWidget {
  const NewChecklistScreen({
    required this.onBack,
    required this.onSaved,
    this.bottomNavigationBar,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onSaved;
  final Widget? bottomNavigationBar;

  @override
  ConsumerState<NewChecklistScreen> createState() => _NewChecklistScreenState();
}

class _Draft {
  final name = TextEditingController();
  DateTime dueAt = DateUtils.addDaysToDate(
    DateUtils.dateOnly(DateTime.now()),
    1,
  ).add(const Duration(hours: 10));
}

class _NewChecklistScreenState extends ConsumerState<NewChecklistScreen> {
  final _formKey = GlobalKey<FormState>();
  final _eventName = TextEditingController();
  final List<_Draft> _drafts = [];
  bool _isSaving = false;

  @override
  void dispose() {
    _eventName.dispose();
    for (final draft in _drafts) {
      draft.name.dispose();
    }
    super.dispose();
  }

  void _addDraft() => setState(() => _drafts.add(_Draft()));

  void _removeDraft(_Draft draft) {
    setState(() => _drafts.remove(draft));
    // Its field still holds the controller until the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => draft.name.dispose());
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final failure = await ref
        .read(tasksProvider.notifier)
        .add(_eventName.text, [
          for (final draft in _drafts)
            TaskDraft(title: draft.name.text.trim(), dueAt: draft.dueAt),
        ]);
    if (!mounted) return;
    setState(() => _isSaving = false);

    if (failure == null) return widget.onSaved();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(failure.message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gold = theme.colorScheme.secondary;

    return Scaffold(
      appBar: AppPageBar(
        title: AppStrings.taskChecklist,
        onBack: widget.onBack,
      ),
      bottomNavigationBar: widget.bottomNavigationBar,
      // Not a lazy list: a field scrolled away must still be validated.
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: AppStrings.taskEventName,
                hint: AppStrings.taskEventName,
                labelColor: gold,
                controller: _eventName,
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? AppStrings.taskRequired
                    : null,
              ),
              SizedBox(height: 24.h),
              if (_drafts.isEmpty)
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinePillButton(
                    label: AppStrings.taskAdd,
                    onPressed: _addDraft,
                  ),
                )
              else ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppStrings.taskHeading,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      onPressed: _addDraft,
                      tooltip: AppStrings.taskAdd,
                      color: gold,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                for (final draft in _drafts)
                  TaskDraftFields(
                    key: ObjectKey(draft),
                    name: draft.name,
                    dueAt: draft.dueAt,
                    onDueChanged: (dueAt) =>
                        setState(() => draft.dueAt = dueAt),
                    onRemove: () => _removeDraft(draft),
                  ),
              ],
              SizedBox(height: 16.h),
              AppButton(
                label: AppStrings.taskSave,
                isLoading: _isSaving,
                onPressed: _drafts.isEmpty ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
