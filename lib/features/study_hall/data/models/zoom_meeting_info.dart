class ZoomMeetingInfo {
  final String meetingNumber;
  final String passcode;
  final String userName;
  final String sdkKey;
  final String token;
  final String email;
  final int duration;

  ZoomMeetingInfo({
    required this.meetingNumber,
    required this.passcode,
    required this.userName,
    required this.sdkKey,
    required this.token,
    required this.email,
    required this.duration,
  });

  factory ZoomMeetingInfo.fromJson(Map<String, dynamic> json) {
    return ZoomMeetingInfo(
      meetingNumber: json['meetingNumber'] as String,
      passcode: json['passcode'] as String,
      userName: json['userName'] as String,
      sdkKey: json['sdkKey'] as String,
      token: json['token'] as String,
      email: json['email'] as String,
      duration: json['duration'] as int,
    );
  }
}
