import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddTaskScreen extends StatelessWidget {

  AddTaskScreen({super.key});

  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Title",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descController,
              decoration: const InputDecoration(
                hintText: "Description",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                await FirestoreService().addTask(
                  titleController.text,
                  descController.text,
                  DateTime.now().toString(),
                  false,
                );

                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}