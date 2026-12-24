import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../shared/widgets/filter_dropdown.dart';
import '../models/library_member.dart';

/// Add/edit member dialog.
class MemberFormDialog extends StatefulWidget {
  const MemberFormDialog({super.key, required this.onSubmit, this.member});

  final Future<String?> Function(MemberInput input) onSubmit;
  final LibraryMember? member;

  @override
  State<MemberFormDialog> createState() => _MemberFormDialogState();
}

class _MemberFormDialogState extends State<MemberFormDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late MemberStatus _status;
  String? _errorKey;
  bool _saving = false;

  bool get _isEdit => widget.member != null;

  @override
  void initState() {
    super.initState();
    final LibraryMember? member = widget.member;
    _name = TextEditingController(text: member?.name ?? '');
    _email = TextEditingController(text: member?.email ?? '');
    _phone = TextEditingController(text: member?.phone ?? '');
    _status = member?.status ?? MemberStatus.active;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) {
      return;
    }
    setState(() => _errorKey = null);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() => _saving = true);
    final String? errorKey = await widget.onSubmit(
      MemberInput(
        id: widget.member?.id,
        name: _name.text,
        email: _email.text,
        phone: _phone.text,
        status: _status,
      ),
    );
    if (!mounted) {
      return;
    }
    if (errorKey == null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _saving = false;
        _errorKey = errorKey;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return AlertDialog(
      title: Text(
        (_isEdit
                ? StringsManager.membersFormTitleEdit
                : StringsManager.membersFormTitleNew)
            .tr(),
      ),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (_errorKey != null) ...<Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ConstantsManager.spaceMd,
                      vertical: ConstantsManager.spaceSm,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _errorKey!.tr(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onErrorContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: ConstantsManager.spaceMd),
                ],
                TextFormField(
                  controller: _name,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (String? value) => (value ?? '').trim().isEmpty
                      ? StringsManager.membersErrorNameRequired.tr()
                      : null,
                  decoration: InputDecoration(
                    labelText: StringsManager.membersFormName.tr(),
                    errorMaxLines: 2,
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (String? value) {
                    final String email = (value ?? '').trim();
                    final bool valid = RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    ).hasMatch(email);
                    return email.isNotEmpty && !valid
                        ? StringsManager.membersErrorEmailInvalid.tr()
                        : null;
                  },
                  decoration: InputDecoration(
                    labelText: StringsManager.membersFormEmail.tr(),
                    errorMaxLines: 2,
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: StringsManager.membersFormPhone.tr(),
                    errorMaxLines: 2,
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FilterDropdown<MemberStatus>(
                    label: StringsManager.membersFormStatus.tr(),
                    value: _status,
                    maxWidth: 220,
                    items: <DropdownMenuItem<MemberStatus>>[
                      DropdownMenuItem<MemberStatus>(
                        value: MemberStatus.active,
                        child: Text(StringsManager.membersStatusActive.tr()),
                      ),
                      DropdownMenuItem<MemberStatus>(
                        value: MemberStatus.suspended,
                        child: Text(StringsManager.membersStatusSuspended.tr()),
                      ),
                    ],
                    onChanged: (MemberStatus value) =>
                        setState(() => _status = value),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: Text(StringsManager.commonCancel.tr()),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(StringsManager.membersFormSave.tr()),
        ),
      ],
    );
  }
}
