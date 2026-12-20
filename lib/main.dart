import 'package:flutter/material.dart';

import 'colors.dart';

class Task {
  String title;
  String time;
  bool isCompleted;
  bool isMainTask;

  Task({
    required this.title,
    required this.time,
    this.isCompleted = false,
    this.isMainTask = false,
  });
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TaskHomePage(),
    );
  }
}

class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage> {
  List<Task> tasks = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  bool makeMainTask = false;

  void showAddTaskDialog() {
    titleController.clear();
    timeController.clear();
    makeMainTask = false;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: AppColors.card,
              title: const Text('New Task'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(hintText: 'Task name'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: timeController,
                    decoration: const InputDecoration(
                      hintText: 'Time (5:30 PM)',
                    ),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Make this my main task'),
                    value: makeMainTask,
                    activeColor: AppColors.accent,
                    onChanged: (value) {
                      setDialogState(() {
                        makeMainTask = value ?? false;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accent,
                  ),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        timeController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      if (makeMainTask) {
                        for (var task in tasks) {
                          task.isMainTask = false;
                        }
                      }

                      tasks.add(
                        Task(
                          title: titleController.text.trim(),
                          time: timeController.text.trim(),
                          isMainTask: makeMainTask,
                        ),
                      );
                    });

                    Navigator.pop(dialogContext);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accent,
                  ),
                  child: const Text('Add Task'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Task? mainTask = tasks.where((task) => task.isMainTask).firstOrNull;
    final otherTasks = tasks.where((task) => !task.isMainTask).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Thursday,17 December',
                style: TextStyle(fontSize: 12, color: AppColors.done),
              ),
              Text(
                'My Tasks',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: AppColors.text,
                ),
              ),
              Text(
                'One Small Step Every Day',
                style: TextStyle(fontSize: 13, color: AppColors.done),
              ),

              const SizedBox(height: 18),

              if (mainTask != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TODAY PRIORITY',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.softText,
                          letterSpacing: 1,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Main task title and completion button
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              mainTask.title,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: AppColors.softText,
                                decoration: mainTask.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                          ),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              setState(() {
                                mainTask.isCompleted = !mainTask.isCompleted;
                              });
                            },
                            icon: Icon(
                              mainTask.isCompleted
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: AppColors.softText,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Time and delete button
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 15,
                            color: AppColors.softText,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            mainTask.time,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.softText,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              setState(() {
                                tasks.remove(mainTask);
                              });
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.softText,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 22),

              Text(
                'OTHER TASKS',
                style: TextStyle(fontSize: 12, color: AppColors.done),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  children: otherTasks.map((task) {
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                task.isCompleted = !task.isCompleted;
                              });
                            },
                            icon: Icon(
                              task.isCompleted
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: AppColors.accent,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.text,
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                          ),
                          Text(
                            task.time,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.done,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              setState(() {
                                tasks.remove(task);
                              });
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Color.fromARGB(255, 129, 4, 35),
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTaskDialog,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.softText,
        child: const Icon(Icons.add, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    timeController.dispose();
    super.dispose();
  }
}
