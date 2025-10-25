import 'package:baes_hub_mk_1/widgets/another_button.dart';
import 'package:flutter/material.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController taskController;
  final VoidCallback onCancel;
  final VoidCallback onSave;
  const DialogBox({
    super.key,
    required this.onCancel,
    required this.onSave,
    required this.taskController,
  });

  @override
  Widget build(BuildContext context) {
    // final listeners = Provider.of<TodoProvider>(context).theList;
    return AlertDialog(
      backgroundColor: const Color.fromARGB(255, 57, 165, 254),
      content: SizedBox(
        height: 150,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //Get user input
              TextField(
                style: TextStyle(color: Colors.white),
                controller: taskController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 117, 193, 255),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  hintText: 'Add a new task',
                  hintStyle: TextStyle(color: Colors.white70),
                ),
              ),
              //Buttons to save and cancel
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  //Button to save
                  AnotherButton(buttonName: 'Save', onPressed: onSave),
                  SizedBox(width: 4),
                  AnotherButton(buttonName: 'Cancel', onPressed: onCancel),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
