class Product {
  final int id;
  final String name;
  final String description;
  final int price;
  final int category;
  final String categoryName;
  final String? imageUrl;
  final bool inStock;
  final int order;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.categoryName,
    this.imageUrl,
    required this.inStock,
    required this.order,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      price: json['price'] as int,
      category: json['category'] as int,
      categoryName: json['category_name'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      inStock: json['in_stock'] as bool? ?? true,
      order: json['order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'category_name': categoryName,
      'image_url': imageUrl,
      'in_stock': inStock,
      'order': order,
    };
  }
}

class ProductCategory {
  final int id;
  final String name;
  final String slug;
  final String description;
  final int order;

  ProductCategory({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.order,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      id: json['id'] as int,
      name: json['name'] as String,
      slug: json['slug'] as String? ?? '',
      description: json['description'] as String? ?? '',
      order: json['order'] as int? ?? 0,
    );
  }
}

