class Task {
  final int? id;
  final String title;
  final String description;
  final String dueDate;
  final String category;
  final int isDone;
  final String? completedAt;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.category,
    this.isDone = 0,
    this.completedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'due_date': dueDate,
      'category': category,
      'is_done': isDone,
      'completed_at': completedAt,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      dueDate: map['due_date'] as String,
      category: map['category'] as String,
      isDone: map['is_done'] as int,
      completedAt: map['completed_at'] as String?,
    );
  }

  Task copyWith({
    int? id,
    String? title,
    String? description,
    String? dueDate,
    String? category,
    int? isDone,
    String? completedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
      isDone: isDone ?? this.isDone,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
