import 'package:flutter/material.dart';

/// Compact bordered dropdown used in search and filter bars.
class FilterDropdown<T> extends StatelessWidget {
  const FilterDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.label,
    this.maxWidth = 260,
  });

  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T> onChanged;

  /// Accessibility label for the field.
  final String label;

  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Semantics(
      label: label,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        height: 40,
        padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: value,
            items: items,
            onChanged: (T? selected) {
              if (selected != null) {
                onChanged(selected);
              }
            },
            isDense: true,
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurface),
            dropdownColor: scheme.surface,
            borderRadius: BorderRadius.circular(8),
            icon: Icon(
              Icons.arrow_drop_down,
              size: 20,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
