class CountStatistics {
  final int coursesCount;
  final int categoryCount;
  final int traineesCount;
  final int trainersCount;

  CountStatistics({
    required this.coursesCount,
    required this.categoryCount,
    required this.traineesCount,
    required this.trainersCount,
  });

  factory CountStatistics.fromJson(Map<String, dynamic> json) {
    return CountStatistics(
      coursesCount: json['coursesCount'] ?? 0,
      categoryCount: json['categoryCount'] ?? 0,
      traineesCount: json['traineesCount'] ?? 0,
      trainersCount: json['trainersCount'] ?? 0,
    );
  }
}
