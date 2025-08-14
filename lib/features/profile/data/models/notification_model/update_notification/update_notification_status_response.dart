class UpdateNotificationStatusResponse {
  final String key;
  final String value;

  UpdateNotificationStatusResponse({
    required this.key,
    required this.value,
  });

  factory UpdateNotificationStatusResponse.fromJson(Map<String, dynamic> json) {
    return UpdateNotificationStatusResponse(
      key: json['key'] as String,
      value: json['value'] as String,
    );
  }
}