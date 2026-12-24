import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/constants_manager.dart';
import '../../core/strings/strings_manager.dart';
import '../models/app_section.dart';
import '../providers/navigation_provider.dart';
import 'app_header.dart';
import 'app_sidebar.dart';

/// Application shell: persistent sidebar on desktop, navigation drawer on
/// smaller screens, fixed header and scrollable main content.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.activeSection,
    required this.breadcrumbLabelKey,
    required this.body,
    this.notificationsCount = 0,
  });

  final AppSection activeSection;
  final String breadcrumbLabelKey;
  final Widget body;
  final int notificationsCount;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _collapsed = false;

  bool get _isDesktop =>
      MediaQuery.sizeOf(context).width >= ConstantsManager.desktopBreakpoint;

  void _showMessage(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  void _handleSectionSelected(AppSection section) {
    if (!_isDesktop) {
      Navigator.of(context).maybePop();
    }
    if (section == widget.activeSection) {
      return;
    }
    context.read<NavigationProvider>().select(section);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDesktop = _isDesktop;

    final Widget sidebar = AppSidebar(
      activeSection: widget.activeSection,
      collapsed: isDesktop && _collapsed,
      onSelectSection: _handleSectionSelected,
      onUtilityTap: () {
        if (!isDesktop) {
          Navigator.of(context).maybePop();
        }
        _showMessage(StringsManager.messageSectionUnavailable.tr());
      },
      onToggleCollapse: isDesktop
          ? () => setState(() => _collapsed = !_collapsed)
          : null,
      onCloseDrawer: isDesktop ? null : () => Navigator.of(context).maybePop(),
    );

    final Widget header = AppHeader(
      breadcrumbLabelKey: widget.breadcrumbLabelKey,
      notificationsCount: widget.notificationsCount,
      onOpenMenu: isDesktop
          ? null
          : () => _scaffoldKey.currentState?.openDrawer(),
      onSearchSubmitted: (_) =>
          _showMessage(StringsManager.messageSearchUnavailable.tr()),
      onNotificationsPressed: () =>
          _showMessage(StringsManager.messageSectionUnavailable.tr()),
    );

    if (isDesktop) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            sidebar,
            Expanded(
              child: Column(
                children: <Widget>[
                  header,
                  Expanded(child: widget.body),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: theme.scaffoldBackgroundColor,
      drawer: Drawer(child: sidebar),
      body: Column(
        children: <Widget>[
          header,
          Expanded(child: widget.body),
        ],
      ),
    );
  }
}
