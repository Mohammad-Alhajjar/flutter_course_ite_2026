import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../core/colors/colors_manager.dart';
import '../../core/constants/constants_manager.dart';
import '../../core/strings/strings_manager.dart';
import '../models/app_section.dart';

/// Persistent navigation sidebar. Expanded width is 250px, collapsed is 76px.
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.activeSection,
    required this.collapsed,
    required this.onSelectSection,
    required this.onUtilityTap,
    this.onToggleCollapse,
    this.onCloseDrawer,
  });

  final AppSection activeSection;
  final bool collapsed;
  final ValueChanged<AppSection> onSelectSection;

  /// Called when a bottom utility entry (help, settings, profile, logout) is
  /// tapped. Those destinations are not built yet.
  final VoidCallback onUtilityTap;

  /// Collapses or expands the sidebar on desktop. Null when not available.
  final VoidCallback? onToggleCollapse;

  /// Closes the mobile drawer. Null on desktop.
  final VoidCallback? onCloseDrawer;

  static const List<_NavEntry> _primaryEntries = <_NavEntry>[
    _NavEntry(
      section: AppSection.dashboard,
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      labelKey: StringsManager.navDashboard,
    ),
    _NavEntry(
      section: AppSection.books,
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book,
      labelKey: StringsManager.navBooks,
    ),
    _NavEntry(
      section: AppSection.members,
      icon: Icons.people_outline,
      activeIcon: Icons.people,
      labelKey: StringsManager.navMembers,
    ),
    _NavEntry(
      section: AppSection.borrowings,
      icon: Icons.assignment_return_outlined,
      activeIcon: Icons.assignment_return,
      labelKey: StringsManager.navBorrowings,
    ),
    _NavEntry(
      section: AppSection.reservations,
      icon: Icons.payments_outlined,
      activeIcon: Icons.payments,
      labelKey: StringsManager.navReservations,
    ),
    _NavEntry(
      section: AppSection.reports,
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      labelKey: StringsManager.navReports,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final double width = collapsed
        ? ConstantsManager.sidebarCollapsedWidth
        : ConstantsManager.sidebarExpandedWidth;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: scheme.surface,
        border: BorderDirectional(
          end: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _BrandHeader(
            collapsed: collapsed,
            onToggleCollapse: onToggleCollapse,
            onCloseDrawer: onCloseDrawer,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(ConstantsManager.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Semantics(
                    label: StringsManager.navPrimaryLabel.tr(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        for (final _NavEntry entry in _primaryEntries)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: ConstantsManager.spaceXs,
                            ),
                            child: _SidebarTile(
                              icon: entry.section == activeSection
                                  ? entry.activeIcon
                                  : entry.icon,
                              label: entry.labelKey.tr(),
                              active: entry.section == activeSection,
                              collapsed: collapsed,
                              onTap: () => onSelectSection(entry.section),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(ConstantsManager.spaceMd),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: scheme.outlineVariant)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (final _UtilityEntry entry in _utilityEntries)
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: ConstantsManager.spaceXs,
                    ),
                    child: _SidebarTile(
                      icon: entry.icon,
                      label: entry.labelKey.tr(),
                      active: false,
                      collapsed: collapsed,
                      foregroundOverride: entry.isDestructive
                          ? ColorsManager.errorText(scheme)
                          : null,
                      onTap: onUtilityTap,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UtilityEntry {
  const _UtilityEntry({
    required this.icon,
    required this.labelKey,
    this.isDestructive = false,
  });

  final IconData icon;
  final String labelKey;
  final bool isDestructive;
}

const List<_UtilityEntry> _utilityEntries = <_UtilityEntry>[
  _UtilityEntry(icon: Icons.help_outline, labelKey: StringsManager.navHelp),
  _UtilityEntry(
    icon: Icons.settings_outlined,
    labelKey: StringsManager.navSettings,
  ),
  _UtilityEntry(
    icon: Icons.account_circle_outlined,
    labelKey: StringsManager.navProfile,
  ),
  _UtilityEntry(
    icon: Icons.logout,
    labelKey: StringsManager.navLogout,
    isDestructive: true,
  ),
];

class _NavEntry {
  const _NavEntry({
    required this.section,
    required this.icon,
    required this.activeIcon,
    required this.labelKey,
  });

  final AppSection section;
  final IconData icon;
  final IconData activeIcon;
  final String labelKey;
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({
    required this.collapsed,
    required this.onToggleCollapse,
    required this.onCloseDrawer,
  });

  final bool collapsed;
  final VoidCallback? onToggleCollapse;
  final VoidCallback? onCloseDrawer;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color hover = scheme.brightness == Brightness.light
        ? scheme.surfaceContainer
        : scheme.surfaceContainerHigh;

    final Widget brand = collapsed
        ? Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.menu_book_outlined,
              size: 20,
              color: scheme.onPrimary,
            ),
          )
        : Row(
            children: <Widget>[
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.menu_book_outlined,
                  size: 20,
                  color: scheme.onPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      StringsManager.brand.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      StringsManager.university.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );

    return Container(
      height: ConstantsManager.headerHeight,
      padding: EdgeInsets.symmetric(
        horizontal: collapsed
            ? ConstantsManager.spaceMd
            : ConstantsManager.spaceXl,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        mainAxisAlignment: collapsed
            ? MainAxisAlignment.center
            : MainAxisAlignment.spaceBetween,
        children: <Widget>[
          if (collapsed)
            Tooltip(message: StringsManager.brand.tr(), child: brand)
          else
            Expanded(child: brand),
          if (onToggleCollapse != null)
            Tooltip(
              message: StringsManager.navToggleSidebar.tr(),
              child: IconButton(
                onPressed: onToggleCollapse,
                icon: Icon(
                  collapsed ? Icons.menu : Icons.menu_open,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                style: IconButton.styleFrom(
                  minimumSize: const Size(32, 32),
                  maximumSize: const Size(32, 32),
                  padding: EdgeInsets.zero,
                  hoverColor: hover,
                ),
              ),
            )
          else if (onCloseDrawer != null)
            Tooltip(
              message: StringsManager.navCloseMenu.tr(),
              child: IconButton(
                onPressed: onCloseDrawer,
                icon: Icon(
                  Icons.close,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                style: IconButton.styleFrom(
                  minimumSize: const Size(32, 32),
                  maximumSize: const Size(32, 32),
                  padding: EdgeInsets.zero,
                  hoverColor: hover,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SidebarTile extends StatelessWidget {
  const _SidebarTile({
    required this.icon,
    required this.label,
    required this.active,
    required this.collapsed,
    required this.onTap,
    this.foregroundOverride,
  });

  final IconData icon;
  final String label;
  final bool active;
  final bool collapsed;
  final VoidCallback onTap;
  final Color? foregroundOverride;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color foreground = active
        ? scheme.onPrimary
        : (foregroundOverride ?? scheme.onSurfaceVariant);
    final Color hover = scheme.brightness == Brightness.light
        ? scheme.surfaceContainer
        : scheme.surfaceContainerHigh;

    return Tooltip(
      message: label,
      child: Material(
        color: active ? scheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          hoverColor: active ? scheme.primary : hover,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: collapsed ? 0 : ConstantsManager.spaceMd,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: collapsed
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: <Widget>[
                Icon(icon, size: 20, color: foreground),
                if (!collapsed) ...<Widget>[
                  const SizedBox(width: ConstantsManager.spaceMd),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: foreground,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                      ),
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
