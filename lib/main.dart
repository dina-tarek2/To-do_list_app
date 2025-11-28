import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:to_do_list_app/screens/Todos_list_page.dart';

void main() async {
  await Hive.initFlutter(); 
  await Hive.openBox('todos'); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To do list App',
      home: TodosListPage(),
    );
  }
}
