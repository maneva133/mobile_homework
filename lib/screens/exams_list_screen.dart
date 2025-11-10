import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({Key? key}) : super(key: key);

  static const String studentIndex = "2024-123456";

  // Статички податоци
  static final List<Exam> exams = [
    Exam(
      subjectName: 'Математика 1',
      dateTime: DateTime(2025, 11, 15, 9, 0),
      rooms: ['Амфитеатар А', 'Амфитеатар Б'],
    ),
    Exam(
      subjectName: 'Физика',
      dateTime: DateTime(2025, 11, 18, 14, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subjectName: 'Програмирање',
      dateTime: DateTime(2025, 11, 20, 10, 0),
      rooms: ['Компјутерска сала 1', 'Компјутерска сала 2'],
    ),
    Exam(
      subjectName: 'Англиски јазик',
      dateTime: DateTime(2025, 11, 12, 11, 0),
      rooms: ['Просторија 201'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2025, 11, 22, 13, 0),
      rooms: ['Амфитеатар В'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2025, 11, 25, 10, 30),
      rooms: ['Компјутерска сала 3'],
    ),
    Exam(
      subjectName: 'Веб развој',
      dateTime: DateTime(2025, 11, 28, 15, 0),
      rooms: ['Лабораторија 2'],
    ),
    Exam(
      subjectName: 'Линеарна алгебра',
      dateTime: DateTime(2025, 11, 10, 16, 0),
      rooms: ['Амфитеатар А'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2025, 12, 1, 9, 0),
      rooms: ['Компјутерска сала 1'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2025, 12, 5, 11, 0),
      rooms: ['Просторија 305'],
    ),
  ];

  List<Exam> _getSortedExams() {
    final sorted = List<Exam>.from(exams);
    sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final sortedExams = _getSortedExams();

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.all(16).copyWith(bottom: 80),
            itemCount: sortedExams.length,
            itemBuilder: (context, index) {
              return ExamCard(
                exam: sortedExams[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExamDetailScreen(
                        exam: sortedExams[index],
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.assignment, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    'Вкупно испити: ${sortedExams.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}