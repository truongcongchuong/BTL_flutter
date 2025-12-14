class Food {
  final int? id;
  final String name;
  final String imageUrl;
  final double price;
  final String description;

  Food({
    this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
      price: json['price'],
      description: json['description']
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image_url': imageUrl,
    'price': price,
    'description': description,
  };
}
