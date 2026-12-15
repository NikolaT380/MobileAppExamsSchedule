import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> _exams = [
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2026, 12, 18, 12, 0),
      rooms: ['Лаб 2', 'Лаб 3', 'Лаб 138', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2026, 11, 14, 9, 0),
      rooms: ['Лаб 12', 'Лаб 13', 'Лаб 215', 'Лаб 138', 'Лаб 117', 'Лаб 200аб', 'Лаб 200в'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 23, 12, 30),
      rooms: ['Лаб 200аб', 'Лаб 215', 'Лаб 200в', 'Лаб 138', 'Лаб 117'],
    ),
    Exam(
      subjectName: 'Објектно ориентирано програмирање',
      dateTime: DateTime(2026, 11, 21, 11, 0),
      rooms: ['Лаб 12', 'Лаб 13', 'Лаб 215', 'Лаб 138', 'Лаб 117', 'Лаб 200аб', 'Лаб 200в'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2027, 2, 5, 8, 30),
      rooms: ['Лаб 2', 'Лаб 3', 'Лаб 138', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 12, 10, 0),
      rooms: ['Лаб 3', 'Лаб 117', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 11, 18, 14, 0),
      rooms: ['Лаб 12', 'Лаб 13', 'Лаб 215', 'Лаб 138', 'Лаб 117', 'Лаб 200аб', 'Лаб 200в'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи и безбедност',
      dateTime: DateTime(2027, 1, 29, 9, 30),
      rooms: ['Лаб 12', 'Лаб 13', 'Лаб 117', 'Лаб 138', 'Лаб 215'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 2, 10, 13, 0),
      rooms: ['Лаб 2', 'Лаб 3', 'Лаб 12', 'Лаб 13'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2026, 11, 16, 10, 30),
      rooms: ['Лаб 3', 'Лаб 117', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2027, 1, 25, 9, 0),
      rooms: ['Лаб 215', 'Лаб 138', 'Лаб 200аб'],
    ),
    Exam(
      subjectName: 'Бизнис статистика',
      dateTime: DateTime(2027, 2, 14, 9, 30),
      rooms: ['АМФ ФИНКИ', 'АМФ МФ', 'ФЕИТ 223', 'ФЕИТ 225', 'ФЕИТ 226'],
    ),
    Exam(
      subjectName: 'Електронска и мобилна трговија',
      dateTime: DateTime(2026, 11, 19, 17, 0),
      rooms: ['Лаб 215', 'Лаб 138', 'Лаб 200аб', 'Лаб 200в', 'Лаб 117'],
    ),
    Exam(
      subjectName: 'Вовед во наука за податоци',
      dateTime: DateTime(2027, 1, 28, 8, 0),
      rooms: ['Лаб 215', 'Лаб 138', 'Лаб 200аб', 'Лаб 200в', 'Лаб 117', 'Лаб 12', 'Лаб 13'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List.from(_exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 213141'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 16),
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          border: Border(
            top: BorderSide(color: Colors.indigo.shade200, width: 1),
          ),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Вкупно испити:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(width: 10),
              Badge(
                backgroundColor: Colors.indigo,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                label: Text(
                  '${sortedExams.length}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}