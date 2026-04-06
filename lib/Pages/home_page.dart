import 'package:flutter/material.dart';
import 'package:todo_app/util/dialog_box.dart';
import '../util/todo_tile.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  List<List<dynamic>> toDoList = [
    ["Complete Homework", false],
    ["Drink 3 litres of water", false],
  ];

  void valueChanged(bool? value, int index) {
    setState(() {
      //value! means that the value is not null i.e treat it like a normal boolean
      toDoList[index][1] =
          value!; //flutter automatically gives new value and we are just rebuilding the ui according to new value
      // toDoList[index][1]=!toDoList[index][1] //manually flipping the value;
    });
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(centerTitle: true, title: Text("TO DO"), elevation: 0),

      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return toDoTile(
            taskName: toDoList[index][0],
            taskCompleted: toDoList[index][1],
            onChanged: (value) => valueChanged(value, index),
          );
        },
      ),
    );
  }
}
