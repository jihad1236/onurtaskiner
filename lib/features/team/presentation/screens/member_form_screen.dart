import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/responsive/sizer.dart';
import '../../../../core/utils/show_failure.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_page_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../domain/entities/team_member.dart';
import '../providers/team_controllers.dart';

/// Adds a team member to [venueId], or edits [memberId].
class MemberFormScreen extends ConsumerWidget {
  const MemberFormScreen({
    required this.venueId,
    required this.onDone,
    this.memberId,
    this.bottomNavigationBar,
    super.key,
  });

  final String venueId;
  final String? memberId;
  final VoidCallback onDone;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppPageBar(title: AppStrings.employeeInformation, onBack: onDone),
      bottomNavigationBar: bottomNavigationBar,
      body: memberId == null
          ? _MemberForm(venueId: venueId, onDone: onDone)
          : LoadableView(
              value: ref.watch(teamMembersProvider),
              onRetry: () => ref.invalidate(teamMembersProvider),
              builder: (members) {
                for (final member in members) {
                  if (member.id == memberId) {
                    return _MemberForm(
                      venueId: venueId,
                      member: member,
                      onDone: onDone,
                    );
                  }
                }
                return const EmptyState(title: AppStrings.memberNotFound);
              },
            ),
    );
  }
}

class _MemberForm extends ConsumerStatefulWidget {
  const _MemberForm({required this.venueId, required this.onDone, this.member});

  final String venueId;
  final TeamMember? member;
  final VoidCallback onDone;

  @override
  ConsumerState<_MemberForm> createState() => _MemberFormState();
}

class _MemberFormState extends ConsumerState<_MemberForm> {
  final _formKey = GlobalKey<FormState>();
  late final _first = TextEditingController(text: widget.member?.firstName);
  late final _last = TextEditingController(text: widget.member?.lastName);
  late final _email = TextEditingController(text: widget.member?.email);
  late final _phone = TextEditingController(text: widget.member?.phone);
  late final _position = TextEditingController(text: widget.member?.position);
  bool _isBusy = false;

  @override
  void dispose() {
    for (final field in [_first, _last, _email, _phone, _position]) {
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _run(Future<Failure?> Function() change) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);
    final failure = await change();
    if (!mounted) return;
    setState(() => _isBusy = false);
    failure == null ? widget.onDone() : showFailure(context, failure);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    _run(
      () => ref
          .read(teamMembersProvider.notifier)
          .save(
            TeamMember(
              id: widget.member?.id ?? '',
              venueId: widget.venueId,
              firstName: _first.text,
              lastName: _last.text,
              email: _email.text,
              phone: _phone.text,
              position: _position.text,
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget field(
      TextEditingController controller,
      String label, {
      TextInputType? keyboard,
      FormFieldValidator<String>? validator,
    }) => Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label),
        validator:
            validator ?? (value) => Validators.required(value?.trim(), label),
      ),
    );

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            field(_first, AppStrings.firstName),
            field(_last, AppStrings.lastName),
            field(
              _email,
              AppStrings.email,
              keyboard: TextInputType.emailAddress,
              validator: (value) => Validators.email(value?.trim()),
            ),
            field(
              _phone,
              AppStrings.phoneNumber,
              keyboard: TextInputType.phone,
            ),
            field(_position, AppStrings.position),
            SizedBox(height: 8.h),
            AppButton(
              label: widget.member == null
                  ? AppStrings.addTeamMember
                  : AppStrings.saveChanges,
              height: 48,
              isLoading: _isBusy,
              onPressed: _save,
            ),
            if (widget.member case final member?) ...[
              SizedBox(height: 12.h),
              AppButton(
                label: AppStrings.delete,
                height: 48,
                outlined: true,
                onPressed: _isBusy
                    ? null
                    : () => _run(
                        () => ref
                            .read(teamMembersProvider.notifier)
                            .delete(member.id),
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
