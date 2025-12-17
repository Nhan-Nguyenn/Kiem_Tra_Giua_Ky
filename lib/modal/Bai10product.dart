class Produc {
  int id;
  String title;
  dynamic price;
  String description;
  String image;
  String category;
  Produc({required this.id,
        required this.title,
        required this.price,
        required this.description,
        required this.image,
        required this.category});
  factory Produc.fromJson(Map<String, dynamic>json){
    return Produc(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      image: json['image'],
      category: json['category'],
    );
  }
}