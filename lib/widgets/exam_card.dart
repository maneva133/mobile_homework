import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    required this.exam,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  bool _isExamPassed() {
    return exam.dateTime.isBefore(DateTime.now());
  }

  String _formatDate(DateTime dateTime) {
    final months = [
      'јан', 'феб', 'мар', 'апр', 'мај', 'јун',
      'јул', 'авг', 'сеп', 'окт', 'ноем', 'дек'
    ];
    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}';
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isPassed = _isExamPassed();
    final cardColor = isPassed
        ? Colors.grey.shade100
        : Colors.blue.shade50;
    final borderColor = isPassed
        ? Colors.grey.shade300
        : Colors.blue.shade300;
    final textColor = isPassed
        ? Colors.grey.shade600
        : Colors.black87;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: borderColor, width: 1.5),
        ),
        color: cardColor,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Наслов на предмет
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        decoration: isPassed
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isPassed
                          ? Colors.grey.shade400
                          : Colors.orange.shade400,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPassed ? 'Поминато' : 'Предстои',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Датум и време
              Row(
                children: [
                  Icon(Icons.calendar_today,
                      size: 18, color: Colors.blue.shade600),
                  const SizedBox(width: 8),
                  Text(
                    _formatDate(exam.dateTime),
                    style: TextStyle(color: textColor, fontSize: 14),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time,
                      size: 18, color: Colors.blue.shade600),
                  const SizedBox(width: 8),
                  Text(
                    _formatTime(exam.dateTime),
                    style: TextStyle(color: textColor, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Простории
              Row(
                children: [
                  Icon(Icons.location_on,
                      size: 18, color: Colors.red.shade600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}