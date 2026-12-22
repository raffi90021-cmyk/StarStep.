
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'colors.dart';
import 'task.dart';
import 'add_task_page.dart';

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

  // الانتقال إلى صفحة إضافة مهمة جديدة
  Future<void> openAddTaskPage() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTaskPage(),
      ),
    );

    if (newTask == null) return;

    setState(() {
      if (newTask.isMainTask) {
        for (var task in tasks) {
          task.isMainTask = false;
        }
      }

      tasks.add(newTask);
    });
  }

  // تنسيق موعد المهمة
  String formatTaskSchedule(DateTime scheduledAt) {
    return DateFormat('d MMM, h:mm a').format(scheduledAt);
  }

  // جزء بناء البطاقات وإدارتها
  @override
  Widget build(BuildContext context) {
    final Task? mainTask =
        tasks.where((task) => task.isMainTask).firstOrNull;

    final otherTasks =
        tasks.where((task) => !task.isMainTask).toList();

    // ربط التاريخ بالحاضر
    final today = DateTime.now();
    final formattedDate =
        DateFormat('EEEE, d MMMM').format(today);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formattedDate,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.done,
                ),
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
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.done,
                ),
              ),

              // بطاقة المهمة الكبرى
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

                      // عنوان المهمة وزر الإنجاز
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
                                mainTask.isCompleted =
                                    !mainTask.isCompleted;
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

                      // موعد المهمة وزر الحذف
                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 15,
                            color: AppColors.softText,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            formatTaskSchedule(
                                mainTask.scheduledAt),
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

              // المهام العادية
              const SizedBox(height: 22),

              Text(
                'OTHER TASKS',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.done,
                ),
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

                      // محتويات بطاقة المهمة
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                task.isCompleted =
                                    !task.isCompleted;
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

                          // عنوان المهمة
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

                          // التاريخ والوقت
                          Text(
                            formatTaskSchedule(task.scheduledAt),
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.done,
                            ),
                          ),

                          // حذف المهمة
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

      // زر إضافة مهمة
      floatingActionButton: FloatingActionButton(
        onPressed: openAddTaskPage,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.softText,
        child: const Icon(
          Icons.add,
          size: 28,
        ),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,
    );
  }
}
