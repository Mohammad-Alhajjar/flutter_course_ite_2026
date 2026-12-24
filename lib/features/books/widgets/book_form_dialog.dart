import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../models/library_book.dart';

/// Add/edit book dialog. Validation messages appear near the inputs and as an
/// inline banner for errors returned by the provider.
class BookFormDialog extends StatefulWidget {
  const BookFormDialog({super.key, required this.onSubmit, this.book});

  final Future<String?> Function(BookInput input) onSubmit;
  final LibraryBook? book;

  @override
  State<BookFormDialog> createState() => _BookFormDialogState();
}

class _BookFormDialogState extends State<BookFormDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _author;
  late final TextEditingController _isbn;
  late final TextEditingController _category;
  late final TextEditingController _total;
  late final TextEditingController _fee;
  String? _errorKey;
  bool _saving = false;

  bool get _isEdit => widget.book != null;

  @override
  void initState() {
    super.initState();
    final LibraryBook? book = widget.book;
    _title = TextEditingController(text: book?.title ?? '');
    _author = TextEditingController(text: book?.author ?? '');
    _isbn = TextEditingController(text: book?.isbn ?? '');
    _category = TextEditingController(text: book?.category ?? '');
    _total = TextEditingController(text: '${book?.totalCopies ?? 1}');
    _fee = TextEditingController(
      text: book == null ? '0' : book.borrowFee.toStringAsFixed(2),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _isbn.dispose();
    _category.dispose();
    _total.dispose();
    _fee.dispose();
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
    final BookInput input = BookInput(
      id: widget.book?.id,
      title: _title.text,
      author: _author.text,
      isbn: _isbn.text,
      category: _category.text,
      totalCopies: int.parse(_total.text.trim()),
      borrowFee: double.parse(_fee.text.trim()),
    );
    setState(() => _saving = true);
    final String? errorKey = await widget.onSubmit(input);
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
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            (_isEdit
                    ? StringsManager.booksFormTitleEdit
                    : StringsManager.booksFormTitleNew)
                .tr(),
          ),
          const SizedBox(height: 2),
          Text(
            StringsManager.booksFormSubtitle.tr(),
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 560,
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
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.error_outline,
                          size: 18,
                          color: scheme.onErrorContainer,
                        ),
                        const SizedBox(width: ConstantsManager.spaceSm),
                        Expanded(
                          child: Text(
                            _errorKey!.tr(),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onErrorContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: ConstantsManager.spaceMd),
                ],
                _field(
                  controller: _title,
                  label: StringsManager.booksFormFieldTitle.tr(),
                  hint: StringsManager.booksFormFieldTitleHint.tr(),
                  validator: (String? value) => (value ?? '').trim().isEmpty
                      ? StringsManager.booksErrorTitleRequired.tr()
                      : null,
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                _responsivePair(
                  left: _field(
                    controller: _author,
                    label: StringsManager.booksFormFieldAuthor.tr(),
                  ),
                  right: _field(
                    controller: _isbn,
                    label: StringsManager.booksFormFieldIsbn.tr(),
                    hint: '978-0-13-468599-1',
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                _responsivePair(
                  left: _field(
                    controller: _category,
                    label: StringsManager.booksFormFieldCategory.tr(),
                    hint: StringsManager.booksFormFieldCategoryHint.tr(),
                  ),
                  right: _field(
                    controller: _total,
                    label: StringsManager.booksFormFieldTotal.tr(),
                    keyboardType: TextInputType.number,
                    validator: (String? value) {
                      final int? parsed = int.tryParse((value ?? '').trim());
                      if (parsed == null || parsed < 0) {
                        return StringsManager.booksErrorTotalInvalid.tr();
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: ConstantsManager.spaceMd),
                _field(
                  controller: _fee,
                  label: StringsManager.booksFormFieldFee.tr(),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (String? value) {
                    final double? parsed = double.tryParse(
                      (value ?? '').trim(),
                    );
                    if (parsed == null || parsed < 0) {
                      return StringsManager.booksErrorFeeInvalid.tr();
                    }
                    return null;
                  },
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
          child: Text(StringsManager.booksFormSave.tr()),
        ),
      ],
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    String? hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.next,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorMaxLines: 2,
      ),
    );
  }

  Widget _responsivePair({required Widget left, required Widget right}) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= 420) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(child: left),
              const SizedBox(width: ConstantsManager.spaceMd),
              Expanded(child: right),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            left,
            const SizedBox(height: ConstantsManager.spaceMd),
            right,
          ],
        );
      },
    );
  }
}
