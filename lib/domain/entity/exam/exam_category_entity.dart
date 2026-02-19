class ExamCategoryEntity {
  final String id;
  final String name;
  final String? parentId;

  ExamCategoryEntity({
    required this.id,
    required this.name,
    this.parentId,
  });
}
