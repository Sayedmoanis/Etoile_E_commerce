class Categoriesmodel {
  final bool success;
  final int count;
  final List<Category> data;

  Categoriesmodel({
    required this.success,
    required this.count,
    required this.data,
  });

  factory Categoriesmodel.fromJson(Map<String, dynamic> json) {
    return Categoriesmodel(
      success: json['success'],
      count: json['count'],
      data: List<Category>.from(json['data'].map((x) => Category.fromJson(x))),
    );
  }
}

class Category {
  final int id;
  final String name;
  final String value;
  final String image;

  Category({
    required this.id,
    required this.name,
    required this.value,
    required this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      value: json['value'],
      image: json['image'],
    );
  }
}
