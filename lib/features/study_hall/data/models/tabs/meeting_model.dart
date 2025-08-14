class MeetingModel {
  final String meetingId;
  final String topic;
  final String joinUrl;
  final DateTime startTime;
  final int duration;
  final MeetingStatus meetingStatus;

  MeetingModel({
    required this.meetingId,
    required this.topic,
    required this.joinUrl,
    required this.startTime,
    required this.duration,
    required this.meetingStatus,
  });

  factory MeetingModel.fromJson(Map<String, dynamic> json) {
    return MeetingModel(
      meetingId: json['meetingId'],
      topic: json['topic'],
      joinUrl: json['joinUrl'],
      startTime: DateTime.parse(json['startTime']),
      duration: json['duration'],
      meetingStatus: MeetingStatus.fromJson(json['meetingStatus']),
    );
  }

  static List<MeetingModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => MeetingModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}

class MeetingStatus {
  final int id;
  final String name;

  MeetingStatus({
    required this.id,
    required this.name,
  });

  factory MeetingStatus.fromJson(Map<String, dynamic> json) {
    return MeetingStatus(
      id: json['id'],
      name: json['name'],
    );
  }
}
