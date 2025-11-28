import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:to_do_list_app/screens/Todos_list_page.dart';

class Helper {
  late TextEditingController title;
  late TextEditingController description;
  late TextEditingController day;
  late TextEditingController time;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  final box = Hive.box('todos');

  // Date Picker
  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      selectedDate = picked;
      day.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  // Time Picker
  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      selectedTime = picked;
      time.text = picked.format(context);
    }
  }

  // Validation
  bool validate() {
    if (title.text.isEmpty) {
      return false;
    }
    return true;
  }

  // Clear all fields
  void clear() {
    title.clear();
    description.clear();
    day.clear();
    time.clear();
    selectedDate = null;
    selectedTime = null;
  }

  // Dispose controllers
  void dispose() {
    title.dispose();
    description.dispose();
    day.dispose();
    time.dispose();
  }

  void saveTodo(int? index) {
    final newTodo = {
      'title': title.text,
      'description': description.text,
      'deadline': day.text,
      'time': time.text, 
      'isDone': false,
    };

    print(box.values.toList()); 
    if (index == null) {
      box.add(newTodo);
    } else {
      box.putAt(index, newTodo);
    }

    clear();
  }

  void intializeControllers(int? index) {
    if (index == null) {
      title = TextEditingController();
      description = TextEditingController();
      day = TextEditingController();
      time = TextEditingController();
    } else {
      final todo = box.getAt(index);
      title = TextEditingController(text: todo['title']);
      description = TextEditingController(text: todo['description']);
      day = TextEditingController(text: todo['deadline']);
      time = TextEditingController(text: todo['time']);
    }
  }

  void deleteAllTodos() {
    box.clear();
  }

  void deleteTodo(int index) {
    box.deleteAt(index);
  }

  Future<dynamic> DeleteDialog(
    BuildContext context,
    String title,
    String content,
    int? index,
  ) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              if (index == null) {
                deleteAllTodos();
                Navigator.pop(context);
              } else {
                deleteTodo(index);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => TodosListPage()),
                );
              }
            },
            child: Text('Delete', style: TextStyle(color: Colors.pink)),
          ),
        ],
      ),
    );
  }
}
