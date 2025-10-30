class CategoryResponse {
  final String id;
  final String name;
  final String description;
  final bool isActive;
  final int order;
  final String createdAt;
  final String updatedAt;
  final String icon;

  CategoryResponse({
    required this.id,
    required this.name,
    required this.description,
    required this.isActive,
    required this.order,
    required this.createdAt,
    required this.updatedAt,
    required this.icon,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      isActive: json['isActive'] ?? false,
      order: json['order'] ?? 0,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'isActive': isActive,
      'order': order,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'icon': icon,
    };
  }
}