class Task {
  final String id;
  final String title;
  final bool done;
  final DateTime? dueAt;

  Task({required this.id, required this.title, this.done = false, this.dueAt});

  Task copyWith({String? id, String? title, bool? done, DateTime? dueAt}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
      dueAt: dueAt ?? this.dueAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'done': done,
        'dueAt': dueAt?.toIso8601String(),
      };

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      done: map['done'] as bool,
      dueAt: map['dueAt'] == null ? null : DateTime.parse(map['dueAt'] as String),
    );
  }
}
