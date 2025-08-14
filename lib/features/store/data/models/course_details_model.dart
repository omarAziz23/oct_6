class CourseDetailsModel {
  final int id;
  final String name;
  final String? mainImagePathUrl;
  final String? shortDescription;
  final String? longDescription;
  final String language;
  final String categoryName;
  final int categoryId;
  final num? price;
  final num? discount;
  final num? totalHour;
  final int? traineeCount;
  final dynamic review;
  final String trainerName;
  final int lecturesCount;
  final List<dynamic> courseLectures;
  final List<Review> reviewsList;

  CourseDetailsModel({
    required this.id,
    required this.name,
    this.mainImagePathUrl,
    this.shortDescription,
    this.longDescription,
    required this.language,
    required this.categoryName,
    required this.categoryId,
    this.price,
    this.discount,
    this.totalHour,
    this.traineeCount,
    this.review,
    required this.trainerName,
    required this.lecturesCount,
    required this.courseLectures,
    required this.reviewsList,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      id: json['id'],
      name: json['name']?.trim() ?? '',
      mainImagePathUrl: json['mainImagePathUrl'],
      shortDescription: json['shortDescrription'],
      longDescription: json['longDescription'],
      language: json['language'] ?? '',
      categoryName: json['categoryName'] ?? '',
      categoryId: json['categoryId'],
      price: json['price'],
      discount: json['discount'],
      totalHour: json['totalHour'],
      traineeCount: json['traineeCount'],
      review: json['review'],
      trainerName: json['trainerName'] ?? '',
      lecturesCount: json['lecturesCount'],
      courseLectures: List<dynamic>.from(json['courseLectures'] ?? []),
      reviewsList: List<Review>.from(json['reviewsList']?.map((x) => Review.fromJson(x)) ?? []),
    );
  }
}

class Review {
  final String clientName;
  final String? clientImage;
  final String review;
  final int rate;

  Review({
    required this.clientName,
    this.clientImage,
    required this.review,
    required this.rate,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      clientName: json['clientName'] as String? ?? 'لا يوجد اسم العميل',
      clientImage: json['clientImage'] as String? ?? 'لا توجد صورة',
      review: json['review'] as String? ?? 'لا يوجد تعليق',
      rate: json['rate'] as int? ?? 0,
    );
  }
}
