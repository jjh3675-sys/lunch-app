class MenuItem {
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final int price;
  final List<String> tags;

  MenuItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.tags,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      price: json['price'] ?? 0,
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
      'tags': tags,
    };
  }
}
