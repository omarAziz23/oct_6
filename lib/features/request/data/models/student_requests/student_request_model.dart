class StudentRequestsResponse {
  final List<StudentRequestModel> studentRequests;
  final bool hasPagination;
  final int total;
  final int perPage;
  final int currentPage;
  final String? nextPageUrl;
  final String? previousPageUrl;

  StudentRequestsResponse({
    required this.studentRequests,
    required this.hasPagination,
    required this.total,
    required this.perPage,
    required this.currentPage,
    this.nextPageUrl,
    this.previousPageUrl,
  });

  factory StudentRequestsResponse.fromJson(Map<String, dynamic> json) {
    return StudentRequestsResponse(
      studentRequests: (json['list'] as List)
          .map((e) => StudentRequestModel.fromJson(e))
          .toList(),
      hasPagination: json['has_pagination'] ?? false,
      total: json['total'],
      perPage: json['per_page'],
      currentPage: json['current_page'],
      nextPageUrl: json['next_page_url'],
      previousPageUrl: json['previous_page_url'],
    );
  }
}

class StudentRequestModel {
  final int id;
  final String type;
  final String date;
  final String profferDate;
  final String notes;
  final int reasonId;
  final String reasonText;
  final String otherReason;
  final String status;
  final String statusReason;
  final String recipient;
  final String editedAt;
  final String fileId;
  final String createdAt;

  StudentRequestModel({
    required this.id,
    required this.type,
    required this.date,
    required this.profferDate,
    required this.notes,
    required this.reasonId,
    required this.reasonText,
    required this.otherReason,
    required this.status,
    required this.statusReason,
    required this.recipient,
    required this.editedAt,
    required this.fileId,
    required this.createdAt,
  });

  factory StudentRequestModel.fromJson(Map<String, dynamic> json) {
    return StudentRequestModel(
      id: json['id'],
      type: json['type'],
      date: json['date'],
      profferDate: json['proffer_date'],
      notes: json['notes'],
      reasonId: json['reason_id'],
      reasonText: json['reason_text'],
      otherReason: json['other_reason'],
      status: json['status'],
      statusReason: json['status_reason'],
      recipient: json['recipient'],
      editedAt: json['edited_at'],
      fileId: json['file_id'] ?? '',
      createdAt: json['created_at'],
    );
  }
}
