import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/colors_manager.dart';
import '../../../core/constants/constants_manager.dart';
import '../../../core/strings/strings_manager.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/section_card.dart';
import '../models/dashboard_notification.dart';

/// Notifications built from live dashboard counts.
class NotificationsList extends StatelessWidget {
  const NotificationsList({super.key, required this.notifications});

  final List<DashboardNotification> notifications;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return SectionCard(
      padding: const EdgeInsets.all(ConstantsManager.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            StringsManager.notificationsTitle.tr(),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: ConstantsManager.spaceMd),
          if (notifications.isEmpty)
            Text(
              StringsManager.notificationsEmpty.tr(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          else
            for (final DashboardNotification notification in notifications)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Icon(
                        _iconFor(notification.topic),
                        size: 18,
                        color: _colorFor(notification.topic, scheme),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _messageFor(notification),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  IconData _iconFor(NotificationTopic topic) => switch (topic) {
    NotificationTopic.overdue => Icons.error_outline,
    NotificationTopic.pending => Icons.pending_actions_outlined,
    NotificationTopic.addedBooks => Icons.check_circle_outline,
  };

  Color _colorFor(NotificationTopic topic, ColorScheme scheme) =>
      switch (topic) {
        NotificationTopic.overdue => ColorsManager.errorText(scheme),
        NotificationTopic.pending => ColorsManager.infoText(scheme),
        NotificationTopic.addedBooks => ColorsManager.successText(scheme),
      };

  String _messageFor(DashboardNotification notification) {
    final Map<String, String> args = <String, String>{
      'count': Formatters.integer(notification.count),
    };
    return switch (notification.topic) {
      NotificationTopic.overdue => StringsManager.notificationsOverdue.tr(
        namedArgs: args,
      ),
      NotificationTopic.pending => StringsManager.notificationsPending.tr(
        namedArgs: args,
      ),
      NotificationTopic.addedBooks => StringsManager.notificationsAddedBooks.tr(
        namedArgs: args,
      ),
    };
  }
}
