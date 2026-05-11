import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/api_services.dart';
import '../services/auth_services.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Map<String, dynamic>? quote;

  @override
  void initState() {
    super.initState();
    loadQuote();
  }

  void loadQuote() async {
    quote = await ApiService().fetchQuote();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService().logout();
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskScreen(),
            ),
          );
        },
      ),
      body: Column(
        children: [

          if (quote != null)
            Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text(quote!['content']),
                subtitle: Text(quote!['author']),
              ),
            ),

          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('tasks')
                  .snapshots(),
              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final tasks = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {

                    final task = tasks[index];

                    return TaskTile(
                      id: task.id,
                      title: task['title'],
                      description: task['description'],
                      date: task['date'],
                      status: task['status'],

                      onChanged: (value) {

                        FirebaseFirestore.instance
                            .collection('tasks')
                            .doc(task.id)
                            .update({
                          'status': value,
                        });
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}