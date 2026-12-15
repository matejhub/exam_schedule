import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            _InfoRow(icon: Icons.calendar_today, text: exam.formattedDate),
            _InfoRow(icon: Icons.access_time, text: exam.formattedTime),
            _InfoRow(icon: Icons.meeting_room, text: exam.roomsText),
            const SizedBox(height: 24),
            Card(
              color: isPast ? Colors.grey.shade300 : Colors.green.shade100,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(isPast ? Icons.check_circle : Icons.timer, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        isPast
                            ? 'Испитот е веќе поминат'
                            : 'Преостанува: ${exam.remainingTime}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}