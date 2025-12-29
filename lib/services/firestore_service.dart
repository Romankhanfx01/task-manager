import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task_model.dart';

final firestoreServiceProvider = Provider<FirestoreService>(
  (ref) => FirestoreService(),
);

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Task collection reference
  CollectionReference<Map<String, dynamic>> get _tasksRef =>
      _db.collection('tasks');

  // Add Task
  Future<void> addTask(TaskModel task) async {
    await _tasksRef.doc(task.id).set(task.toMap());
  }

  // Update Task
  Future<void> updateTask(TaskModel task) async {
    await _tasksRef.doc(task.id).update(task.toMap());
  }

  // Delete Task
  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  }

  // Stream of Tasks for a specific user
  Stream<List<TaskModel>> getTasks(String userId) {
    return _tasksRef
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final tasks = snapshot.docs
          .map((doc) => TaskModel.fromMap(doc.data()))
          .toList();
      // Sort client-side to avoid needing a composite index immediately
      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return tasks;
    });
  }

  // Toggle Completion
  Future<void> toggleTaskCompletion(String taskId, bool isCompleted) async {
    await _tasksRef.doc(taskId).update({'isCompleted': isCompleted});
  }
}
