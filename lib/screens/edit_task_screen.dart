import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class EditTaskScreen extends StatelessWidget {

  final String id;
  final String title;
  final String description;
  final String date;
  final bool status;

  EditTaskScreen({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
  });

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {

    final titleController = TextEditingController(text: title);
    final descController = TextEditingController(text: description);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Task"),
      ),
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

                await firestoreService.updateTask(
                  id,
                  titleController.text,
                  descController.text,
                  date,
                  status,
                );

                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}