import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    required this.exam,
    Key? key,
  }) : super(key: key);

  String _formatFullDateTime(DateTime dateTime) {
    final months = [
      'Јануари', 'Февруари', 'Март', 'Април', 'Мај', 'Јуни',
      'Јули', 'Август', 'Септември', 'Октомври', 'Ноември', 'Декември'
    ];
    final days = [
      'понеделник', 'вторник', 'среда', 'четвртак',
      'петок', 'сабота', 'недела'
    ];
    final dayName = days[dateTime.weekday - 1];
    final monthName = months[dateTime.month - 1];

    return '$dayName, ${dateTime.day} $monthName ${dateTime.year}\n'
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPassed = exam.dateTime.isBefore(now);
    final difference = exam.dateTime.difference(now);

    String timeRemaining = '';
    if (isPassed) {
      timeRemaining = 'Испитот е поминат';
    } else {
      final days = difference.inDays;
      final hours = difference.inHours % 24;
      timeRemaining = '$days дена, $hours часа';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        centerTitle: true,
      ),    
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isPassed
                      ? [Colors.grey.shade400, Colors.grey.shade600]
                      : [Colors.blue.shade400, Colors.blue.shade700],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exam.subjectName,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPassed ? 'Поминато' : 'Предстои',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildDetailSection(
              title: 'Време преостанато',
              icon: Icons.hourglass_bottom,
              content: timeRemaining,
              color: isPassed ? Colors.grey : Colors.orange,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              title: 'Датум и време',
              icon: Icons.calendar_today,
              content: _formatFullDateTime(exam.dateTime),
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            _buildDetailSection(
              title: 'Простории',
              icon: Icons.location_on,
              content: exam.rooms.join('\n'),
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection({
    required String title,
    required IconData icon,
    required String content,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}