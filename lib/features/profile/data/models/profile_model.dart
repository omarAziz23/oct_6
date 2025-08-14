class UserModel {
  final int id;
  final String name;
  final String? email;
  final String code;
  final String phone;
  final String? address;
  final String? personalImage;
  final Branch branch;
  final AcademicYear academicYear;
  final Category category;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.code,
    required this.phone,
    this.address,
    this.personalImage,
    required this.branch,
    required this.academicYear,
    required this.category,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      code: json['code'],
      phone: json['phone'],
      address: json['address'],
      personalImage: json['personalImage'],
      branch: Branch.fromJson(json['branch']),
      academicYear: AcademicYear.fromJson(json['academicYear']),
      category: Category.fromJson(json['category']),
    );
  }
}

class Branch {
  final int id;
  final String name;

  Branch({
    required this.id,
    required this.name,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      name: json['name'],
    );
  }
}

class AcademicYear {
  final int id;
  final int year;

  AcademicYear({
    required this.id,
    required this.year,
  });

  factory AcademicYear.fromJson(Map<String, dynamic> json) {
    return AcademicYear(
      id: json['id'],
      year: json['year'],
    );
  }
}

class Category {
  final int id;
  final String name;

  Category({
    required this.id,
    required this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
    );
  }
}
