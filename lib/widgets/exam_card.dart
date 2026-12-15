import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final cardColor = isPast ? Colors.grey.shade300 : Colors.green.shade100;
    final accent = isPast ? Colors.grey.shade700 : Colors.green.shade800;

    return Card(
      color: cardColor,
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: accent,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(exam.formattedDate),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(exam.formattedTime),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.meeting_room, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.roomsText)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
