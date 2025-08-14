class ResultResponse {
  final List<Term> terms;
  final String allMarksDegree;

  ResultResponse({required this.terms, required this.allMarksDegree});

  factory ResultResponse.fromJson(Map<String, dynamic> json) {
    return ResultResponse(
      terms: (json['terms'] as List).map((e) => Term.fromJson(e)).toList(),
      allMarksDegree: json['all_marks_degree'],
    );
  }
}

class Term {
  final bool termSuccess;
  final String termDegree;
  final String term;
  final int termNumber;
  final List<Subject> subjects;

  Term({
    required this.termSuccess,
    required this.termDegree,
    required this.term,
    required this.termNumber,
    required this.subjects,
  });

  factory Term.fromJson(Map<String, dynamic> json) {
    return Term(
      termSuccess: json['term_success'] == 'true',
      termDegree: json['term_degree'],
      term: json['term'],
      termNumber: json['term_number'],
      subjects: (json['subjects'] as List).map((subject) => Subject.fromJson(subject)).toList(),
    );
  }

  static List<Term> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Term.fromJson(json)).toList();
  }
}

class Subject {
  final String id;
  final String subjectName;
  final String degree;
  final String color;

  Subject({
    required this.id,
    required this.subjectName,
    required this.degree,
    required this.color,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      subjectName: json['subject_name'],
      degree: json['degree'],
      color: json['color'],
    );
  }
}
