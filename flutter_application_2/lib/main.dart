import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Goal {
  String title;
  String description;
  double progress; // progress between 0.0 to 1.0
  Goal({required this.title, required this.description, required this.progress});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Goal> goalList = [
    Goal(title: "Morning Workout", description: "30 mins of exercise", progress: 0.6),
    Goal(title: "Read a Book", description: "Finish 2 chapters", progress: 0.4),
    Goal(title: "Drink Water", description: "8 glasses of water", progress: 0.8),
    Goal(title: "Project Work", description: "Complete UI Design", progress: 0.3),
    Goal(title: "Meditation", description: "10 minutes mindfulness", progress: 0.9),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Goal Tracker (ListView)",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Goal Tracker App"),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: goalList.length,
          itemBuilder: (context, index) {
            final goal = goalList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: Text(
                      goal.title[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(goal.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(goal.description),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: goal.progress,
                        backgroundColor: Colors.grey[300],
                        color: Colors.teal,
                        minHeight: 6,
                      ),
                    ],
                  ),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Goal Update"),
                          content: Text(
                              "You’ve updated your goal: ${goal.title}! Keep going 💪"),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("OK"))
                          ],
                        ),
                      );
                    },
                    child: const Text("Update"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Selected: ${goal.title}"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
                const Divider(),
              ],
            );
          },
        ),
      ),
    );
  }
}
