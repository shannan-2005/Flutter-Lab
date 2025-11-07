import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Form key
  final _formKey = GlobalKey<FormState>();

  // Controllers for input fields
  final _goalController = TextEditingController();
  final _targetController = TextEditingController();

  // List to store goals
  final List<Map<String, String>> _goals = [];

  // Method to add new goal
  void _addGoal() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _goals.add({
          "goal": _goalController.text,
          "target": _targetController.text,
        });
        _goalController.clear();
        _targetController.clear();
      });
    }
  }

  // Method to show confirmation dialog
  void _markCompleted(String goal) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Goal Completed!"),
        content: Text("You have completed the goal: $goal 🎯"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Goal Tracker App",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Goal Tracker App"),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        backgroundColor: const Color.fromARGB(255, 218, 243, 233),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Input fields
                TextFormField(
                  controller: _goalController,
                  decoration: const InputDecoration(
                    labelText: "Enter Goal Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a goal name";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _targetController,
                  decoration: const InputDecoration(
                    labelText: "Enter Target (e.g., 5 days, 10 tasks)",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your target";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Add Goal button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _addGoal,
                  child: const Text("Add Goal"),
                ),
                const SizedBox(height: 15),

                // Display goals dynamically
                Expanded(
                  child: _goals.isEmpty
                      ? const Center(
                          child: Text(
                            "No goals added yet!",
                            style: TextStyle(
                                fontSize: 18, color: Colors.black54),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _goals.length,
                          itemBuilder: (context, index) {
                            final goal = _goals[index];
                            return ListTile(
                              leading: const Icon(Icons.flag,
                                  color: Colors.teal),
                              title: Text(goal["goal"] ?? ""),
                              subtitle:
                                  Text("Target: ${goal["target"] ?? ""}"),
                              trailing: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () =>
                                    _markCompleted(goal["goal"] ?? ""),
                                child: const Text("Done"),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
