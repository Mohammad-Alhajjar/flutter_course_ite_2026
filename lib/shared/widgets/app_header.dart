import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/colors/colors_manager.dart';
import '../../core/constants/constants_manager.dart';
import '../../core/localization/localization_manager.dart';
import '../../core/strings/strings_manager.dart';
import '../../core/utils/text_styles.dart';
import '../../features/settings/providers/app_settings_provider.dart';

/// Top application header: breadcrumb, search, language and theme switches,
/// notifications and administrator profile.
class AppHeader extends StatefulWidget {
  const AppHeader({
    super.key,
    required this.breadcrumbLabelKey,
    required this.onSearchSubmitted,
    required this.onNotificationsPressed,
    this.onOpenMenu,
    this.notificationsCount = 0,
  });

  /// Translation key of the current page, shown after the brand.
  final String breadcrumbLabelKey;

  final ValueChanged<String> onSearchSubmitted;
  final VoidCallback onNotificationsPressed;

  /// Opens the navigation drawer on small screens. Null on desktop.
  final VoidCallback? onOpenMenu;

  final int notificationsCount;

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _toggleLanguage() async {
    final AppSettingsProvider settings = context.read<AppSettingsProvider>();
    final Locale next = LocalizationManager.toggled(context.locale);
    await settings.setLanguageCode(next.languageCode);
    if (!mounted) {
      return;
    }
    await context.setLocale(next);
  }

  Future<void> _toggleTheme() async {
    await context.read<AppSettingsProvider>().toggleTheme();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final AppSettingsProvider settings = context.watch<AppSettingsProvider>();
    final bool isDark = settings.isDarkMode;
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      height: ConstantsManager.headerHeight,
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      padding: EdgeInsets.symmetric(horizontal: ConstantsManager.space2xl),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          final bool showSearch = width >= 820;
          final bool showProfileText = width >= 1000;
          final bool showThemeLabel = width >= 560;

          return Row(
            children: <Widget>[
              if (widget.onOpenMenu != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: ConstantsManager.spaceSm,
                  ),
                  child: IconButton(
                    onPressed: widget.onOpenMenu,
                    tooltip: StringsManager.navOpenMenu.tr(),
                    icon: Icon(Icons.menu, color: scheme.onSurfaceVariant),
                  ),
                ),
              Expanded(
                child: Semantics(
                  label: StringsManager.breadcrumbLabel.tr(),
                  child: Row(
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          StringsManager.brand.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: ConstantsManager.spaceSm,
                        ),
                        child: Icon(
                          isRtl ? Icons.chevron_left : Icons.chevron_right,
                          size: 16,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          widget.breadcrumbLabelKey.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (showSearch) ...<Widget>[
                const SizedBox(width: ConstantsManager.spaceMd),
                SizedBox(
                  width: 256,
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: widget.onSearchSubmitted,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: StringsManager.headerSearchPlaceholder.tr(),
                      prefixIcon: const Icon(Icons.search, size: 18),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: ConstantsManager.spaceMd,
                        vertical: ConstantsManager.spaceSm,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(width: ConstantsManager.spaceMd),
              _HeaderChipButton(
                tooltip: StringsManager.headerSwitchLanguage.tr(),
                icon: Icons.language,
                label: context.locale.languageCode.toUpperCase(),
                onPressed: _toggleLanguage,
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              _HeaderChipButton(
                tooltip: StringsManager.headerToggleTheme.tr(),
                icon: isDark
                    ? Icons.dark_mode_outlined
                    : Icons.light_mode_outlined,
                label: showThemeLabel
                    ? (isDark
                          ? StringsManager.headerThemeDark.tr()
                          : StringsManager.headerThemeLight.tr())
                    : null,
                onPressed: _toggleTheme,
              ),
              const SizedBox(width: ConstantsManager.spaceSm),
              _NotificationButton(
                count: widget.notificationsCount,
                onPressed: widget.onNotificationsPressed,
              ),
              const SizedBox(width: ConstantsManager.spaceMd),
              Container(
                padding: const EdgeInsetsDirectional.only(
                  start: ConstantsManager.spaceMd,
                ),
                decoration: BoxDecoration(
                  border: BorderDirectional(
                    start: BorderSide(color: scheme.outlineVariant),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        StringsManager.adminInitials.tr(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (showProfileText) ...<Widget>[
                      const SizedBox(width: ConstantsManager.spaceSm),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            StringsManager.adminName.tr(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge,
                          ),
                          Text(
                            StringsManager.adminRole.tr(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderChipButton extends StatelessWidget {
  const _HeaderChipButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.label,
  });

  final String tooltip;
  final IconData icon;
  final String? label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color background = scheme.brightness == Brightness.light
        ? scheme.surfaceContainerLow
        : scheme.surfaceContainerHigh;
    final Color hover = scheme.brightness == Brightness.light
        ? scheme.surfaceContainer
        : scheme.surfaceContainerHigh;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          hoverColor: hover,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(icon, size: 16, color: scheme.onSurface),
                if (label != null) ...<Widget>[
                  const SizedBox(width: 6),
                  Text(
                    label!,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count, required this.onPressed});

  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color background = scheme.brightness == Brightness.light
        ? scheme.surfaceContainerLow
        : scheme.surfaceContainerHigh;

    return Tooltip(
      message: StringsManager.headerNotifications.tr(),
      child: SizedBox(
        width: 36,
        height: 36,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Material(
              color: background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: scheme.outlineVariant),
              ),
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 36,
                  height: 36,
                  child: Icon(
                    Icons.notifications_none,
                    size: 20,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ),
            if (count > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ColorsManager.errorColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: ColorsManager.onErrorColor)
                        .tabular,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
