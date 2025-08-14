class LectureScheduleModel {
  final int tableId;
  final String tableName;
  final int sectionId;
  final int termId;
  final String currentTerm;
  final List<TableDay> tableDays;

  LectureScheduleModel({
    required this.tableId,
    required this.tableName,
    required this.sectionId,
    required this.termId,
    required this.currentTerm,
    required this.tableDays,
  });

  factory LectureScheduleModel.fromJson(Map<String, dynamic> json) {
    return LectureScheduleModel(
      tableId: json['s_table_id'],
      tableName: json['s_table_name'],
      sectionId: json['s_table_section_id'],
      termId: json['s_table_term_id'],
      currentTerm: json['current_term'],
      tableDays: (json['table_days'] as List).map((e) => TableDay.fromJson(e)).toList(),
    );
  }
}

class TableDay {
  final String day;
  final int dayNumber;
  final List<DaySubject> daySubjects;

  TableDay({
    required this.day,
    required this.dayNumber,
    required this.daySubjects,
  });

  factory TableDay.fromJson(Map<String, dynamic> json) {
    return TableDay(
      day: json['s_table_day'],
      dayNumber: json['s_table_day_number'],
      daySubjects: (json['day_subjects'] as List).map((e) => DaySubject.fromJson(e)).toList(),
    );
  }
}

class DaySubject {
  final String from;
  final String to;
  final String doctor;
  final String subject;
  final String notes;
  final String chamber;

  DaySubject({
    required this.from,
    required this.to,
    required this.doctor,
    required this.subject,
    required this.notes,
    required this.chamber,
  });

  factory DaySubject.fromJson(Map<String, dynamic> json) {
    return DaySubject(
      from: json['from'],
      to: json['to'],
      doctor: json['doctor'],
      subject: json['subject'],
      notes: json['notes'] ?? '',
      chamber: json['chamber'],
    );
  }
}
