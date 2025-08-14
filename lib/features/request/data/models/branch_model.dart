class BranchModel {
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

  BranchModel({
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

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      branchId: json['branch_id'],
      branchName: json['branch_name'],
      branchTitle: json['branch_title'],
      license: json['license'],
      address: json['address'],
      picture: json['picture'],
      mobile: json['mobile'],
      whatsapp: json['whatsapp'],
      email: json['email'],
      institution: json['institution'],
      facebook: json['facebook'],
      googleMap: json['google_map'],
    );
  }

  static List<BranchModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => BranchModel.fromJson(json)).toList();
  }

  @override
  String toString() => branchName;
}
