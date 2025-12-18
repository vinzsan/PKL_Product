class RevisiModel {
  final String title;
  final bool isCompleted;
  final List<TaskModel> tasks;

  const RevisiModel({
    required this.title,
    required this.isCompleted,
    required this.tasks,
  });

  RevisiModel copyWith({
    String? title,
    bool? isCompleted,
    List<TaskModel>? tasks,
  }) {
    return RevisiModel(
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      tasks: tasks ?? this.tasks,
    );
  }
}

class TaskModel {
  final String name;
  final bool isChecked;

  const TaskModel({
    required this.name,
    required this.isChecked,
  });

  TaskModel copyWith({
    String? name,
    bool? isChecked,
  }) {
    return TaskModel(
      name: name ?? this.name,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}