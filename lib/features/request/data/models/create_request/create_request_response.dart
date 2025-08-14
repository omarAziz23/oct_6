class CreateRequestResponse {
  final String key;
  final String value;

  CreateRequestResponse({
    required this.key,
    required this.value,
  });

  factory CreateRequestResponse.fromJson(Map<String, dynamic> json) {
    return CreateRequestResponse(
      key: json['key'] as String,
      value: json['value'] as String,
    );
  }
}
