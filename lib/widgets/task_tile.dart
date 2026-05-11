import 'package:flutter/material.dart';
import '../screens/edit_task_screen.dart';
import '../services/firestore_service.dart';

class TaskTile extends StatelessWidget {

  final String id;
  final String title;
  final String description;
  final String date;
  final bool status;
  final Function(bool?) onChanged;

  const TaskTile({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(

        title: Text(title),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            Text(date),
          ],
        ),

        leading: Checkbox(
          value: status,
          onChanged: onChanged,
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditTaskScreen(
                      id: id,
                      title: title,
                      description: description,
                      date: date,
                      status: status,
                    ),
                  ),
                );
              },
            ),

            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {

                await FirestoreService().deleteTask(id);
              },
            ),
          ],
        ),
      ),
    );
  }
}