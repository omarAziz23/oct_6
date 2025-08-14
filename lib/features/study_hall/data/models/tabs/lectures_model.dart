class LectureModel {
  final int lectureId;
  final String lectureName;
  final String? lectureLocalName;
  final int lectureSort;
  final List<LectureMedia> lectureMedia;

  LectureModel({
    required this.lectureId,
    required this.lectureName,
    this.lectureLocalName,
    required this.lectureSort,
    required this.lectureMedia,
  });

  factory LectureModel.fromJson(Map<String, dynamic> json) {
    return LectureModel(
      lectureId: json['lectureId'] ?? 0,
      lectureName: json['lectureName'] ?? 'لا يوجد',
      lectureLocalName: json['lectureLocalName'] ?? 'لا يوجد',
      lectureSort: json['lectureSort'] ?? 0,
      lectureMedia: List<LectureMedia>.from(
        json['lectureMedia'].map((x) => LectureMedia.fromJson(x)),
      ),
    );
  }
  static List<LectureModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => LectureModel.fromJson(json)).toList();
  }
}

class LectureMedia {
  final int mediaId;
  final String mediaName;
  final String? media;
  final String? videoUrl;

  LectureMedia({
    required this.mediaId,
    required this.mediaName,
    this.media,
    this.videoUrl,
  });

  factory LectureMedia.fromJson(Map<String, dynamic> json) {
    return LectureMedia(
      mediaId: json['mediaId'] ?? 0,
      mediaName: json['mediaName'] ?? 'لا يوجد',
      media: json['media'],
      videoUrl: json['videoUrl'],
    );
  }
}
