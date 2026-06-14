class NotificationModel {
  final String title;
  final String subtitle;
  final String time;
  final String type;
  final DateTime date;
  bool isRead;

  NotificationModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    required this.date,
    this.isRead = false,
  });
}