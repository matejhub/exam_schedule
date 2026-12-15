class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate =>
      '${dateTime.day.toString().padLeft(2, '0')}.'
          '${dateTime.month.toString().padLeft(2, '0')}.'
          '${dateTime.year}';

  String get formattedTime =>
      '${dateTime.hour.toString().padLeft(2, '0')}:'
          '${dateTime.minute.toString().padLeft(2, '0')}';

  String get roomsText => rooms.join(', ');

  /// Формат: "X дена, Y часа"
  String get remainingTime {
    final diff = dateTime.difference(DateTime.now());
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }
}
