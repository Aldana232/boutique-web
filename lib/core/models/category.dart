class Category {
  final int id;
  final String name;
  final String description;
  final String iconName;
  final String colorCode;

  Category({
    required this.id,
    required this.name,
    required this.description,
    this.iconName = 'dress',
    this.colorCode = '#F8BBD9',
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      iconName: json['iconName'] ?? 'dress',
      colorCode: json['colorCode'] ?? '#F8BBD9',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorCode': colorCode,
    };
  }
}