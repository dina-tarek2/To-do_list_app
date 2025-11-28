import 'package:flutter/material.dart';
import 'package:to_do_list_app/Helper.dart';
import 'package:to_do_list_app/screens/Todos_list_page.dart';
import 'package:to_do_list_app/widgets/Circular_button_with_text_widget.dart';
import 'package:to_do_list_app/widgets/text_field_widget.dart';

class AddOrViewandeditPage extends StatefulWidget {
  const AddOrViewandeditPage({super.key, this.index});

  final int? index;

  @override
  State<AddOrViewandeditPage> createState() => _AddOrViewandeditPageState();
}

class _AddOrViewandeditPageState extends State<AddOrViewandeditPage> {
  final _formKey = GlobalKey<FormState>(); //important
  final helper = Helper();

  @override
  void initState() {
    helper.intializeControllers(widget.index);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new),
        ),

        title: Text(widget.index == null ? 'Add task' : 'Edit Task'),
        centerTitle: true,

        actions: [
          if (widget.index != null)
            IconButton(
              onPressed: () {
                helper.DeleteDialog(
                  context,
                  'Delete Task',
                  'Are you sure you want to delete this task?',
                  widget.index,
                );
                setState(() {});
              },
              icon: Icon(Icons.delete_rounded, color: Colors.blue, size: 31),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 26,
              children: [
                ///Title
                CustomTextField(controller: helper.title, label: 'Title'),

                ///Description
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.2,
                  child: CustomTextField(
                    controller: helper.description,
                    label: 'Description',
                    isRequired: false,
                    textAlignVertical: TextAlignVertical.top,
                    expand: true,
                    maxLines: null,
                  ),
                ),

                ///Specific Date
                CustomTextField(
                  controller: helper.day,
                  label: 'End Day',
                  suffix: Icon(Icons.calendar_today, color: Colors.grey),
                  readOnly: true,
                  onTap: () => helper.selectDate(context),
                ),

                ///Time
                CustomTextField(
                  controller: helper.time,
                  label: 'End Time',
                  suffix: Icon(Icons.timer, color: Colors.grey),
                  readOnly: true,
                  isRequired: false,
                  onTap: () => helper.selectTime(context),
                ),

                ///Button
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),

                Center(
                  child: CircularButtonWithText(
                    width: MediaQuery.of(context).size.width * 1.0,
                    text: widget.index == null ? 'ADD TODO' : 'Edit TODO',
                    padding: 22,
                    backgroundColor: Colors.blue,
                    onPressed: () {
                      //important
                      if (_formKey.currentState!.validate()) {
                        print('Form is valid!');

                        helper.saveTodo(widget.index);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.pinkAccent,
                            content: Text(
                              widget.index == null
                                  ? 'TO-DO saved successfully!'
                                  : 'TO-DO updated successfully!',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TodosListPage(),
                          ),
                        );
                      } else {
                        print('Form has errors!');
                      }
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
