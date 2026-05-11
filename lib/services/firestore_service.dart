import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference tasks =
  FirebaseFirestore.instance.collection('tasks');

  Future addTask(
      String title,
      String description,
      String date,
      bool status,
      ) async {
    await tasks.add({
      'title': title,
      'description': description,
      'date': date,
      'status': status,
    });
  }

  Future updateTask(
      String id,
      String title,
      String description,
      String date,
      bool status,
      ) async {
    await tasks.doc(id).update({
      'title': title,
      'description': description,
      'date': date,
      'status': status,
    });
  }

  Future deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}