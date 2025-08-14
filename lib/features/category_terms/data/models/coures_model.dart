class CourseModel {
  final int id;
  final String name;
  final String mainImagePathUrl;
  final String shortDescription;
  final String longDescription;
  final String language;
  final String category;
  final String semester;
  final num? totalHour;
  final num reviewsCount;
  final num traineeCount;
  final num averageRate;
  final List<CourseIndex> courseIndex;
  final List<Review> reviewsList;

  CourseModel({
    required this.id,
    required this.name,
    required this.mainImagePathUrl,
    required this.shortDescription,
    required this.longDescription,
    required this.language,
    required this.category,
    required this.semester,
    required this.totalHour,
    required this.traineeCount,
    required this.reviewsCount,
    required this.averageRate,
    required this.courseIndex,
    required this.reviewsList,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    num toNum(dynamic value) {
      if (value is num) return value;
      return num.tryParse(value?.toString() ?? '') ?? 0;
    }

    return CourseModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString().trim() ?? 'لا يوجد اسم الدورة',
      mainImagePathUrl: json['mainImagePathUrl']?.toString().trim() ?? 'لا توجد صورة',
      shortDescription: json['shortDescription']?.toString().trim() ?? 'لا يوجد وصف',
      longDescription: json['longDescription']?.toString().trim() ?? 'لا يوجد وصف',
      language: json['language']?.toString().trim() ?? 'غير محدد',
      category: json['category']?.toString().trim() ?? 'غير محدد',
      semester: json['semester']?.toString().trim() ?? 'غير محدد',
      totalHour: json['totalHour'],
      traineeCount: toNum(json['traineeCount']),
      reviewsCount: toNum(json['reviewsCount']),
      averageRate: toNum(json['averageRate']),
      courseIndex: (json['courseIndex'] as List?)?.map((e) => CourseIndex.fromJson(e as Map<String, dynamic>)).toList() ?? <CourseIndex>[],
      reviewsList: (json['reviewsList'] as List?)?.map((e) => Review.fromJson(e as Map<String, dynamic>)).toList() ?? <Review>[],
    );
  }
}

class CourseIndex {
  final String name;
  final num sort;

  CourseIndex({
    required this.name,
    required this.sort,
  });

  factory CourseIndex.fromJson(Map<String, dynamic> json) {
    num toNum(dynamic value) {
      if (value is num) return value;
      return num.tryParse(value?.toString() ?? '') ?? 0;
    }

    return CourseIndex(
      name: json['name']?.toString().trim() ?? 'لا يوجد اسم',
      sort: toNum(json['sort']),
    );
  }
}

class Review {
  final String clientName;
  final String? clientImage;
  final String review;
  final num rate;

  Review({
    required this.clientName,
    this.clientImage,
    required this.review,
    required this.rate,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    num toNum(dynamic value) {
      if (value is num) return value;
      return num.tryParse(value?.toString() ?? '') ?? 0;
    }

    return Review(
      clientName: json['clientName']?.toString().trim() ?? 'لا يوجد اسم العميل',
      clientImage: json['clientImage']?.toString().trim(),
      review: json['review']?.toString().trim() ?? 'لا يوجد تعليق',
      rate: toNum(json['rate']),
    );
  }
}
