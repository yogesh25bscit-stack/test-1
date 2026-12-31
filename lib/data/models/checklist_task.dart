class ChecklistTask {
  const ChecklistTask({
    required this.id,
    required this.title,
    required this.category,
    this.isCompleted = false,
    this.isCustom = false,
  });

  final String id;
  final String title;
  final String category;
  final bool isCompleted;
  final bool isCustom;

  ChecklistTask copyWith({
    String? id,
    String? title,
    String? category,
    bool? isCompleted,
    bool? isCustom,
  }) {
    return ChecklistTask(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'isCompleted': isCompleted,
        'isCustom': isCustom,
      };

  factory ChecklistTask.fromJson(Map<String, dynamic> json) {
    return ChecklistTask(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String? ?? 'General',
      isCompleted: json['isCompleted'] as bool? ?? false,
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }
}
