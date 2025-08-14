class RecentCoursesRequest {
  final int pageNumber;
  final int pageSize;
  final List<int> categoryId;

  RecentCoursesRequest({required this.pageNumber, required this.pageSize, required this.categoryId});

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'categoryId': categoryId,
    };
  }
}
