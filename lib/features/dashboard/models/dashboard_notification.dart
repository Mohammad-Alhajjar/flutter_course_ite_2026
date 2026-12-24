/// Topic of a dashboard notification. The count is real data and the text is
/// built from a translation template.
enum NotificationTopic { overdue, addedBooks, pending }

class DashboardNotification {
  const DashboardNotification({required this.topic, required this.count});

  final NotificationTopic topic;
  final int count;
}
