class ServiceModel {
  final int id;
  final int categoryId;
  final String name;
  final int price;
  final int duration;
  final String description;
  final String status;

  ServiceModel({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.duration,
    required this.description,
    required this.status,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'],
      categoryId: json['category_id'],
      name: json['name'],
      price: json['price'],
      duration: json['duration'],
      description: json['description'] ?? '',
      status: json['status'],
    );
  }
}
