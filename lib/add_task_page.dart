import 'package:flutter/material.dart';

import 'package:intl/intl.dart';

import 'colors.dart';

import 'task.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

//بناء هيكل الواجهة
class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool makeMainTask = false;
  DateTime selectedDateTime = DateTime.now();

  Future<void> selectTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(selectedDateTime),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.accent,
              onPrimary: AppColors.softText,
              surface: AppColors.card,
              onSurface: AppColors.text,
              secondary: AppColors.accent,
              onSecondary: AppColors.softText,
              secondaryContainer: AppColors.accent,
              onSecondaryContainer: AppColors.softText,
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedTime != null) {
      setState(() {
        selectedDateTime = DateTime(
          selectedDateTime.year,
          selectedDateTime.month,
          selectedDateTime.day,
          pickedTime.hour,
          pickedTime.minute,
        );
      });
    }
  }

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
            primary: AppColors.accent,
            onPrimary: AppColors.softText, 
            secondary: AppColors.accent, 
            onSecondary: Colors.white, 
            surface: AppColors.card, 
            onSurface: AppColors.text,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.accent,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        selectedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          selectedDateTime.hour,
          selectedDateTime.minute,
        );
      });
    }
  }

  void saveTask() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final newTask = Task(
      title: titleController.text.trim(),
      scheduledAt: selectedDateTime,
      isMainTask: makeMainTask,
    );
    Navigator.pop(context, newTask);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //عناصر رأس الصفحة
                  Row(
                    children: [
                      //التواصل بين الواجهات وايقونة الرجوع
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                        color: AppColors.accent,
                      ),
                      //لعرض عنوان الواجهة
                      const Text(
                        'New Task',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text,
                        ),
                      ),
                    ],
                  ),

                  const Text(
                    'Title',
                    style: TextStyle(fontSize: 16, color: AppColors.done),
                  ),
                  const SizedBox(height: 10),
                  //حقل عنوان المهمة
                  TextFormField(
                    controller: titleController,
                    cursorColor: const Color.fromARGB(255, 130, 50, 70),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 19,
                      ),
                      hintStyle: const TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                      hintText: 'What do you want to do?',
                      filled: true,
                      fillColor: AppColors.card,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(
                          color: AppColors.softText,
                          width: 1.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(
                          color: AppColors.softText,
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: const BorderSide(
                          color: AppColors.softText,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please write a title first';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 28),
                  const Text(
                    'Date',
                    style: TextStyle(fontSize: 16, color: AppColors.done),
                  ),
                  const SizedBox(height: 10),

                  InkWell(
                    onTap: selectDate,
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppColors.softText,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: AppColors.text,
                          ),
                          const SizedBox(width: 14),
                          Text(
                            DateFormat('EEE, d MMM yyyy')
                                .format(selectedDateTime),
                            style: const TextStyle(
                              fontSize: 20,
                              color: AppColors.text,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.accent,
                          ),
                        ],
                      ),
                    ),
                  ),
                  //فقرة خانة الوقت
                  const SizedBox(height: 28),

                  const Text(
                    'Time',
                    style: TextStyle(fontSize: 16, color: AppColors.done),
                  ),
                  const SizedBox(height: 10),

                  InkWell(
                    onTap: selectTime,
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppColors.softText,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time, color: AppColors.text),
                          const SizedBox(width: 14),
                          Text(
                            TimeOfDay.fromDateTime(selectedDateTime)
                                .format(context),
                            style: const TextStyle(
                              fontSize: 20,
                              color: AppColors.text,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.accent,
                          ),
                        ],
                      ),
                    ),
                  ),
                  //خيار المهمة الكبرى
                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Make it My main Task',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'shown in the big card today',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: makeMainTask,
                          activeColor: AppColors.softText,
                          activeTrackColor: AppColors.accent,
                          onChanged: (value) {
                            setState(() {
                              makeMainTask = value;
                            });
                          },
                          inactiveThumbColor: AppColors.softText,
                          inactiveTrackColor: AppColors.background,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 68,
                    child: ElevatedButton(
                      onPressed: saveTask,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: AppColors.softText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Save Task',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    timeController.dispose();
    super.dispose();
  }
}
