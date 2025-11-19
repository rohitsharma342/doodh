class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final DateTime freshnessDate;
  final String description;
  final String supplier;
  final double rating;
  final int reviewCount;
  final bool isOrganic;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.freshnessDate,
    required this.description,
    required this.supplier,
    required this.rating,
    required this.reviewCount,
    required this.isOrganic,
    required this.category,
  });

  bool get isFresh {
    final now = DateTime.now();
    return freshnessDate.isAfter(now);
  }

  int get freshnessDays {
    final now = DateTime.now();
    return freshnessDate.difference(now).inDays;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
      image: json['image'],
      freshnessDate: DateTime.parse(json['freshnessDate']),
      description: json['description'],
      supplier: json['supplier'],
      rating: json['rating'].toDouble(),
      reviewCount: json['reviewCount'],
      isOrganic: json['isOrganic'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'freshnessDate': freshnessDate.toIso8601String(),
      'description': description,
      'supplier': supplier,
      'rating': rating,
      'reviewCount': reviewCount,
      'isOrganic': isOrganic,
      'category': category,
    };
  }
}