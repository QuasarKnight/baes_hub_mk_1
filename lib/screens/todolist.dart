import 'package:baes_hub_mk_1/constants/tododatabase.dart';
import 'package:baes_hub_mk_1/widgets/dialog_box.dart';
import 'package:baes_hub_mk_1/widgets/todo_tile.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class Todolist extends StatefulWidget {
  const Todolist({super.key});

  @override
  State<Todolist> createState() => _TodolistState();
}

class _TodolistState extends State<Todolist> {
  final _myBox = Hive.box('myBox');
  final TextEditingController taskController = TextEditingController();
  Tododatabase dataBase = Tododatabase();
  //Checkbox is tapped
  void changeCheckBox(bool? isitChecked, int index, List<dynamic> currentTask) {
    setState(() {
      currentTask[index][1] = !currentTask[index][1];
    });
    dataBase.updateDataBase();
  }

  deleteTask(int index) {
    setState(() {
      dataBase.theList.removeAt(index);
    });
    dataBase.updateDataBase();
  }

  saveTask() {
    setState(() {
      dataBase.theList.add([taskController.text, false]);
      Navigator.of(context).pop();
      taskController.clear();
    });
    dataBase.updateDataBase();
  }

  void createTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          taskController: taskController,
          onCancel: Navigator.of(context).pop,
          onSave: saveTask,
        );
      },
    );
  }

  @override
  void initState() {
    //Checks if this is the first time running the app
    super.initState();
    if (_myBox.get('TODO') == null) {
      dataBase.createInitialData();
    } else {
      dataBase.loadData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromRGBO(12, 72, 167, 1),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tasks',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontFamily: 'Koulen',
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.paste, color: Colors.white, size: 22),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[300],
        onPressed: createTask,
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(12, 72, 167, 1),
                  Color.fromRGBO(34, 0, 84, 1),
                ],
              ),
            ),
          ),
          Column(
            children: [
              SizedBox(height: 50),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: dataBase.theList.length,
                  itemBuilder: (context, index) {
                    final singleTask = dataBase.theList[index];
                    return TodoTile(
                      taskname: singleTask[0],
                      isCompleted: singleTask[1],
                      onChaged: (value) =>
                          changeCheckBox(value, index, dataBase.theList),
                      deleteTask: (p0) => deleteTask(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
