class FiltersData {
  final List<FilterItem> courseLevel;
  final List<FilterItem> category;
  final List<FilterItem> courseLanguages;
  final List<FilterItem> offers;

  FiltersData({
    required this.courseLevel,
    required this.category,
    required this.courseLanguages,
    required this.offers,
  });

  factory FiltersData.fromJson(Map<String, dynamic> json) {
    return FiltersData(
      courseLevel: (json['courseLevel'] as List<dynamic>).map((e) => FilterItem.fromJson(e)).toList(),
      category: (json['category'] as List<dynamic>).map((e) => FilterItem.fromJson(e)).toList(),
      courseLanguages: (json['courseLanguages'] as List<dynamic>).map((e) => FilterItem.fromJson(e)).toList(),
      offers: (json['offers'] as List<dynamic>).map((e) => FilterItem.fromJson(e)).toList(),
    );
  }
}

class FilterItem {
  final int id;
  final String name;

  FilterItem({
    required this.id,
    required this.name,
  });

  factory FilterItem.fromJson(Map<String, dynamic> json) {
    return FilterItem(
      id: json['id'],
      name: json['name'],
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FilterItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
