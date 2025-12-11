class Product {
  int? id;
  String title;
  double price;
  String description;
  String image;

  Product({
    this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    price: (json['price'] as num).toDouble(),
    description: json['description'],
    image: json['image'],
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'price': price,
    'description': description,
    'image': image,
  };
}