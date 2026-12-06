class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
    required this.material,
    required this.dimensions,
    required this.color,
    required this.featured,
  });
  final String id,
      name,
      category,
      image,
      description,
      material,
      dimensions,
      color;
  // Kuruş kullanımı, sepet toplamında ondalık yuvarlama hatalarını önler.
  final int price;
  final bool featured;
  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    price: json['price'] as int,
    image: json['image'] as String,
    description: json['description'] as String,
    material: json['material'] as String,
    dimensions: json['dimensions'] as String,
    color: json['color'] as String,
    featured: json['featured'] as bool? ?? false,
  );
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'price': price,
    'image': image,
    'description': description,
    'material': material,
    'dimensions': dimensions,
    'color': color,
    'featured': featured,
  };
}

String money(int cents) {
  final whole = (cents ~/ 100).toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (match) => '${match[1]}.',
  );
  return '$whole,${(cents % 100).toString().padLeft(2, '0')} ₺';
}

String normalize(String value) => value
    .replaceAll('İ', 'i')
    .replaceAll('I', 'ı')
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('ş', 's')
    .replaceAll('ğ', 'g')
    .replaceAll('ü', 'u')
    .replaceAll('ö', 'o')
    .replaceAll('ç', 'c');
