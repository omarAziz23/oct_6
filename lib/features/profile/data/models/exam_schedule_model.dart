class ExamScheduleModel {
  final int id;
  final String name;
  final int group;
  final String type;
  final List<ExamEntry> dayExams;

  ExamScheduleModel({
    required this.id,
    required this.name,
    required this.group,
    required this.type,
    required this.dayExams,
  });

  factory ExamScheduleModel.fromJson(Map<String, dynamic> json) {
    return ExamScheduleModel(
      id: json['id'],
      name: json['name'],
      group: json['group'],
      type: json['type'],
      dayExams: (json['subjects'] as List).map((e) => ExamEntry.fromJson(e)).toList(),
    );
  }

  static List<ExamScheduleModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ExamScheduleModel.fromJson(json)).toList();
  }
}

class ExamEntry {
  final int id;
  final String exam;
  final String place;
  final String date;
  final String day;
  final String start;
  final String end;
  final String notes;

  ExamEntry({
    required this.id,
    required this.exam,
    required this.place,
    required this.date,
    required this.day,
    required this.start,
    required this.end,
    required this.notes,
  });

  factory ExamEntry.fromJson(Map<String, dynamic> json) {
    return ExamEntry(
      id: json['id'],
      exam: json['exam'],
      place: json['place'],
      date: json['date'],
      day: json['day'],
      start: json['start'],
      end: json['end'],
      notes: json['notes'] ?? '',
    );
  }
}
