import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Goal Tracker',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Goal Tracker',
            style: TextStyle(fontSize: 22, letterSpacing: 5),
          ),
          backgroundColor: const Color.fromARGB(255, 175, 215, 236),
          centerTitle: true,
        ),
        body: ListView(
          children: const [
            GoalItem(
              goalName: 'Exercise Regularly',
              imageUrl: 'assets/images/exercise.jpg',
              progress: 0.7,
              deadline: '2025-12-31',
            ),
            GoalItem(
              goalName: 'Read 20 Books',
              imageUrl: 'assets/images/reading.jpg',
              progress: 0.45,
              deadline: '2025-10-30',
            ),
            GoalItem(
              goalName: 'Learn Flutter',
              imageUrl: 'assets/images/flutter.jpg',
              progress: 0.9,
              deadline: '2025-11-15',
            ),
            GoalItem(
              goalName: 'Save for Vacation',
              imageUrl: 'assets/images/vacation.jpg',
              progress: 0.5,
              deadline: '2025-12-20',
            ),
            GoalItem(
              goalName: 'Eat Healthy',
              imageUrl: 'assets/images/healthy.jpg',
              progress: 0.6,
              deadline: '2025-12-01',
            ),
          ],
        ),
      ),
    );
  }
}

class GoalItem extends StatelessWidget {
  final String goalName, imageUrl, deadline;
  final double progress;

  const GoalItem({
    super.key,
    required this.goalName,
    required this.imageUrl,
    required this.progress,
    required this.deadline,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM yyyy');

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 2,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            width: 130,
            height: 130,
            child: Image.asset(imageUrl, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  goalName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.grey[300],
                  color: Colors.blueAccent,
                ),
                const SizedBox(height: 8),
                Text(
                  'Progress: ${(progress * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  'Deadline: ${dateFormat.format(DateTime.parse(deadline))}',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('"$goalName" marked as updated!'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Update Progress'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
