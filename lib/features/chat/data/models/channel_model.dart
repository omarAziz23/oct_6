class ChannelModel {
  final int channelId;
  final String name;
  final int arrange;
  final int isRead;
  final int counter;
  final String lastMessage;
  final String image;
  final String date;

  ChannelModel({
    required this.channelId,
    required this.name,
    required this.arrange,
    required this.isRead,
    required this.counter,
    required this.lastMessage,
    required this.image,
    required this.date,
  });

  factory ChannelModel.fromJson(Map<String, dynamic> json) {
    return ChannelModel(
      channelId: json['channel_id'] ?? 0,
      name: json['name'] ?? '',
      arrange: json['arrange'] ?? 0,
      isRead: json['is_read'] ?? 0,
      counter: json['counter'] ?? 0,
      lastMessage: json['last_message'] ?? '',
      image: json['image'] ?? '',
      date: json['date'] ?? '',
    );
  }

  static List<ChannelModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ChannelModel.fromJson(json)).toList();
  }
}
