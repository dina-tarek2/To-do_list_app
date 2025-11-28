import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:to_do_list_app/Helper.dart';
import 'package:to_do_list_app/screens/Add_or_View&Edit_page.dart';

class TodosListPage extends StatelessWidget {
  const TodosListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final helper = Helper();
    final box = helper.box;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          ValueListenableBuilder(
            valueListenable: box.listenable(),
            builder: (context, value, _) => value.isEmpty
                ? SizedBox.shrink()
                : IconButton(
                    onPressed: () {
                      helper.DeleteDialog(
                        context,
                        'Delete All Tasks',
                        'Are you sure you want to delete All tasks?',
                        null,
                      );
                    },
                    icon: Icon(
                      Icons.delete_rounded,
                      color: Colors.pinkAccent,
                      size: 31,
                    ),
                  ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ValueListenableBuilder(
          valueListenable: box.listenable(),
          builder: (context, valueBox, _) {
            if (valueBox.isEmpty) {
              return Center(
                child: Text(
                  'No Tasks Yet!',
                  style: TextStyle(fontSize: 24, color: Colors.grey),
                ),
              );
            }
            return ListView.builder(
              itemCount: valueBox.length,
              itemBuilder: (context, index) {
                final todo = valueBox.getAt(index);
                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: 30.0,
                    right: 7,
                    left: 7,
                  ),
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddOrViewandeditPage(index: index),
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(
                          color: Colors.white,
                          width: 1.0, // Thickness of the border
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(
                              0.8,
                            ), 
                            spreadRadius: 0, 
                            blurRadius: 10, 
                            offset: Offset(0, 3), // direction of shadow (x,y)
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Column(
                            spacing: 9,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                todo['title'].trim().isEmpty
                                    ? 'No Title'
                                    : todo['title'],
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 20.0,
                                ),
                              ),
                              Text(
                                todo['description'].trim().isEmpty
                                    ? 'No Description'
                                    : todo['description'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              
                              Row(
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.access_time_filled_sharp,
                                    color: Colors.pink.shade100,
                                  ),
                                  Text(
                                    (todo['time'].toString().trim().isEmpty ||
                                            todo['time'] == null)
                                        ? 'No Time'
                                        : todo['time'].toString(),
                                    style: TextStyle(
                                      color: Colors.pink.shade100,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          Transform.scale(
                            scale: 1.5,
                            child: Checkbox(
                              value: todo['isDone'] ?? false,
                              onChanged: (value) {
                                final updatedTodo = Map.from(todo);
                                updatedTodo['isDone'] = value ?? false;
                                valueBox.putAt(index, updatedTodo);
                              },
                              activeColor: Colors.pink.shade100,
                              checkColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),

      ///button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddOrViewandeditPage()),
          );
        },
        tooltip: 'Add a TODO',
        heroTag:
            "add_todo", //important if you have more than this global button in this page or other pages
        backgroundColor: Colors.blue.shade200,
        foregroundColor: Colors.white,
        elevation: 180.0, //shadow
        shape: CircleBorder(), //to make button circular more
        child: Icon(Icons.add_circle_outlined, size: 31),
      ),
    );
  }
}
