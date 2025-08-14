class AcademyContact {
  final int id;
  final String? mail;
  final String? hotline;
  final String? phone;
  final String? facebook;
  final String? twitter;
  final String? instagram;
  final String? linkedin;
  final String? youtube;
  final String? tiktok;

  AcademyContact({
    required this.id,
    this.mail,
    this.hotline,
    this.phone,
    this.facebook,
    this.twitter,
    this.instagram,
    this.linkedin,
    this.youtube,
    this.tiktok,
  });

  factory AcademyContact.fromJson(Map<String, dynamic> json) {
    return AcademyContact(
      id: json['id'],
      mail: json['mail'],
      hotline: json['hotline'],
      phone: json['phone'],
      facebook: json['facebook'],
      twitter: json['twitter'],
      instagram: json['instagram'],
      linkedin: json['linkedin'],
      youtube: json['youtube'],
      tiktok: json['tiktok'],
    );
  }
}
