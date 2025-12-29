import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task_model.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';

// Provider for the list of tasks for the current user
final tasksStreamProvider = StreamProvider.autoDispose<List<TaskModel>>((ref) {
  final authState = ref.watch(authStateProvider);

  return authState.when(
    data: (user) {
      if (user == null) return Stream.value([]);
      return ref.read(firestoreServiceProvider).getTasks(user.uid);
    },
    loading: () => Stream.value([]),
    error: (_, _) => Stream.value([]),
  );
});

// Filter provider using the new Notifier API (Riverpod 3.0 compatible)
enum TaskFilter { all, pending, completed }

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => TaskFilter.all;

  void setFilter(TaskFilter filter) {
    state = filter;
  }
}

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(
  TaskFilterNotifier.new,
);

// Filtered tasks provider
final filteredTasksProvider = Provider<List<TaskModel>>((ref) {
  final tasksAsync = ref.watch(tasksStreamProvider);
  final filter = ref.watch(taskFilterProvider);

  return tasksAsync.maybeWhen(
    data: (tasks) {
      switch (filter) {
        case TaskFilter.all:
          return tasks;
        case TaskFilter.completed:
          return tasks.where((task) => task.isCompleted).toList();
        case TaskFilter.pending:
          return tasks.where((task) => !task.isCompleted).toList();
      }
    },
    orElse: () => [],
  );
});

// Stats provider
final taskStatsProvider = Provider<Map<String, int>>((ref) {
  final tasksAsync = ref.watch(tasksStreamProvider);
  return tasksAsync.maybeWhen(
    data: (tasks) {
      final total = tasks.length;
      final done = tasks.where((t) => t.isCompleted).length;
      final pending = total - done;
      return {'total': total, 'done': done, 'pending': pending};
    },
    orElse: () => {'total': 0, 'done': 0, 'pending': 0},
  );
});
