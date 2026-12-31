class SecurityTip {
  const SecurityTip({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.isChecklistItem,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final bool isChecklistItem;
}
