import 'category.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final Category category;
  final double rating;
  final int reviewCount;
  final List<String> sizes;
  final List<String> colors;
  final bool inStock;
  final bool isFeatured;
  final double? discountPrice;
  final String material;
  final String brand;
  final Map<String, String> measurements; // Ej: {"chest": "92cm", "length": "65cm"}
  final List<String> features; // Características especiales
  final String careInstructions; // Instrucciones de cuidado
  final int stockQuantity;
  final List<String> images; // Múltiples imágenes

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.sizes = const [],
    this.colors = const [],
    this.inStock = true,
    this.isFeatured = false,
    this.discountPrice,
    this.material = '',
    this.brand = '',
    this.measurements = const {},
    this.features = const [],
    this.careInstructions = '',
    this.stockQuantity = 0,
    this.images = const [],
  });

  bool get hasDiscount => discountPrice != null && discountPrice! < price;
  
  double get finalPrice => discountPrice ?? price;
  
  double get discountPercentage => hasDiscount 
    ? ((price - discountPrice!) / price * 100) 
    : 0.0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      category: Category.fromJson(json['category']),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
      sizes: List<String>.from(json['sizes'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      inStock: json['inStock'] ?? true,
      isFeatured: json['isFeatured'] ?? false,
      discountPrice: (json['discountPrice'] as num?)?.toDouble(),
      material: json['material'] ?? '',
      brand: json['brand'] ?? '',
      measurements: Map<String, String>.from(json['measurements'] ?? {}),
      features: List<String>.from(json['features'] ?? []),
      careInstructions: json['careInstructions'] ?? '',
      stockQuantity: json['stockQuantity'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category.toJson(),
      'rating': rating,
      'reviewCount': reviewCount,
      'sizes': sizes,
      'colors': colors,
      'inStock': inStock,
      'isFeatured': isFeatured,
      'discountPrice': discountPrice,
      'material': material,
      'brand': brand,
      'measurements': measurements,
      'features': features,
      'careInstructions': careInstructions,
      'stockQuantity': stockQuantity,
      'images': images,
    };
  }
}