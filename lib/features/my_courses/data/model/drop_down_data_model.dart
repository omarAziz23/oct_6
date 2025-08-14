class DropDownDataModel {
  final List<Governorate> governorates;
  final List<Section> sections;
  final List<Branch> branches;
  final List<Qualifications> qualifications;
  final List<Acquaintances> acquaintances;

  DropDownDataModel({
    required this.governorates,
    required this.sections,
    required this.branches,
    required this.qualifications,
    required this.acquaintances,
  });

  factory DropDownDataModel.fromJson(Map<String, dynamic> json) {
    final list = json['list'] as Map<String, dynamic>;

    List<Governorate> govs = (list['governorates'] as List)
        .map((item) => Governorate.fromJson(item))
        .toList();

    List<Section> sections = (list['sections'] as List)
        .map((item) => Section.fromJson(item))
        .toList();

    List<Branch> branches = (list['branches'] as List)
        .map((item) => Branch.fromJson(item))
        .toList();

    List<Qualifications> qualifications = (list['qualifications'] as List)
        .map((item) => Qualifications.fromJson(item))
        .toList();

    List<Acquaintances> acquaintances = (list['acquaintances'] as List)
        .map((item) => Acquaintances.fromJson(item))
        .toList();

    return DropDownDataModel(
      governorates: govs,
      sections: sections,
      branches: branches,
      qualifications: qualifications,
      acquaintances: acquaintances,
    );
  }
}

class Governorate {
  final int id;
  final String name;

  Governorate({required this.id, required this.name});

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد',
    );
  }

  // Override toString so the dropdown shows the name
  @override
  String toString() => name;
}

class Section {
  final int id;
  final String name;
  final String description;
  final String picture;

  Section({
    required this.id,
    required this.name,
    required this.description,
    required this.picture,
  });

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد',
      description: json['description'] ?? 'لا يوجد',
      picture: json['picture'] ?? 'لا يوجد',
    );
  }

  // Override toString so the dropdown shows the name
  @override
  String toString() => name;
}

class Branch {
  final int branchId;
  final String branchName;
  final String branchTitle;
  final String license;
  final String address;
  final String picture;
  final String mobile;
  final String whatsapp;
  final String email;
  final String institution;
  final String facebook;
  final String googleMap;

  Branch({
    required this.branchId,
    required this.branchName,
    required this.branchTitle,
    required this.license,
    required this.address,
    required this.picture,
    required this.mobile,
    required this.whatsapp,
    required this.email,
    required this.institution,
    required this.facebook,
    required this.googleMap,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      branchId: json['branch_id'] ?? 0,
      branchName: json['branch_name'] ?? 'لا يوجد',
      branchTitle: json['branch_title'] ?? 'لا يوجد',
      license: json['license'] ?? 'لا يوجد',
      address: json['address'] ?? 'لا يوجد',
      picture: json['picture'] ?? 'لا يوجد',
      mobile: json['mobile'] ?? 'لا يوجد',
      whatsapp: json['whatsapp'] ?? 'لا يوجد',
      email: json['email'] ?? 'لا يوجد',
      institution: json['institution'] ?? 'لا يوجد',
      facebook: json['facebook'] ?? 'لا يوجد',
      googleMap: json['google_map'] ?? 'لا يوجد',
    );
  }

  // Override toString so the dropdown shows the name
  @override
  String toString() => branchName;
}

class Qualifications {
  final int id;
  final String name;

  Qualifications({required this.id, required this.name});

  factory Qualifications.fromJson(Map<String, dynamic> json) {
    return Qualifications(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد',
    );
  }

  // Override toString so the dropdown shows the name
  @override
  String toString() => name;
}

class Acquaintances {
  final int id;
  final String name;

  Acquaintances({required this.id, required this.name});

  factory Acquaintances.fromJson(Map<String, dynamic> json) {
    return Acquaintances(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد',
    );
  }

  // Override toString so the dropdown shows the name
  @override
  String toString() => name;
}
