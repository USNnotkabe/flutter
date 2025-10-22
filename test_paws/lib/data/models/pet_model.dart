class Pet {
  final int id;
  final String petName;
  final String category; // 'dog' or 'cat'
  final int age;
  final String breed;
  final String gender; // 'male' or 'female'
  final String color;
  final String description;
  final double price;
  final String listingType; // 'sell' or 'adopt'
  final String status; // 'available' or 'adopted'
  final String allergies;
  final String medications;
  final String foodPreferences;
  final String? imageUrl;

  Pet({
    required this.id,
    required this.petName,
    required this.category,
    required this.age,
    required this.breed,
    required this.gender,
    required this.color,
    required this.description,
    required this.price,
    required this.listingType,
    required this.status,
    required this.allergies,
    required this.medications,
    required this.foodPreferences,
    this.imageUrl,
  });

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'] ?? 0,
      petName: json['pet_name'] ?? '',
      category: json['category'] ?? '',
      age: json['age'] ?? 0,
      breed: json['breed'] ?? '',
      gender: json['gender'] ?? '',
      color: json['color'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] != null
          ? double.parse(json['price'].toString())
          : 0.0,
      listingType: json['listing_type'] ?? 'adopt',
      status: json['status'] ?? 'available',
      allergies: json['allergies'] ?? '',
      medications: json['medications'] ?? '',
      foodPreferences: json['food_preferences'] ?? '',
      imageUrl: json['image'] ?? json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pet_name': petName,
      'category': category,
      'age': age,
      'breed': breed,
      'gender': gender,
      'color': color,
      'description': description,
      'price': price,
      'listing_type': listingType,
      'status': status,
      'allergies': allergies,
      'medications': medications,
      'food_preferences': foodPreferences,
    };
  }

  // Helper getters
  bool get isCat => category.toLowerCase() == 'cat';
  bool get isDog => category.toLowerCase() == 'dog';
  bool get isForAdoption => listingType.toLowerCase() == 'adopt';
  bool get isForSale => listingType.toLowerCase() == 'sell';
  bool get isAvailable => status.toLowerCase() == 'available';
  bool get isAdopted => status.toLowerCase() == 'adopted';
}
