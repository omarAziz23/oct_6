class StudyHallArgs {
  final String courseName;
  final int courseId;
  final int? type;

  StudyHallArgs({
    required this.courseName,
    required this.courseId,
    this.type,
  });
}
