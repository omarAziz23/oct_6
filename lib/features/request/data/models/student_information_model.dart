class StudentInformationModel {
  final String name;
  final String code;
  final int year;
  final String nationalId;
  final String branch;
  final String section;
  final String fileStatus;
  final int termId;
  final String image;
  final String studentClass;
  final String country;

  StudentInformationModel({
    required this.name,
    required this.code,
    required this.year,
    required this.nationalId,
    required this.branch,
    required this.section,
    required this.fileStatus,
    required this.termId,
    required this.image,
    required this.studentClass,
    required this.country,
  });

  factory StudentInformationModel.fromJson(Map<String, dynamic> json) {
    return StudentInformationModel(
      name: json['name'],
      code: json['code'],
      year: json['year'],
      nationalId: json['national_id'],
      branch: json['branch'],
      section: json['section'],
      fileStatus: json['file_status'],
      termId: json['term_id'],
      image: json['image'],
      studentClass: json['class'],
      country: json['country'],
    );
  }
}
