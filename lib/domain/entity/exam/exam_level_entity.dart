class ExamLevelEntity {
  final String id;
  final String name;
  final String slug;
  final int ordinal;

  ExamLevelEntity({
    required this.id,
    required this.name,
    required this.slug,
    this.ordinal = 0,
  });
}
