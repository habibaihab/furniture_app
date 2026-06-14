class ProductModel {
  final String image;
  final String title;
  final String category;
  final String? description;
  final double price;
  final double rating;
  final bool isNew;
  final bool isBestSeller;

  ProductModel({
    required this.image,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.isNew, required this.isBestSeller, required this.description,
  });
}
List<ProductModel> products = [
  ProductModel(
    image: "assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png",
    description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
    title: "Modern Chair",
    category: "Chairs",
    price: 12500,
    rating: 4.8,
    isNew: true,
    isBestSeller: true
  ),

  ProductModel(
    image: "assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png",
    title: "Wood Table",
    category: "Tables",
      description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
    price: 8000,
    rating: 4.5,
    isNew: true,
    isBestSeller: true
  ),
  ProductModel(
    image: "assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png",
    title: "Modern Chair",
      description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
    category: "Chairs",
    price: 12500,
    rating: 4.8,
    isNew: true,
    isBestSeller: false
  ),
  ProductModel(
    image: "assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png",
    title: "Wood Table",
    description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
    category: "Tables",
    price: 8000,
    rating: 4.5,
    isNew: true,
    isBestSeller: false
  ),
];
List<ProductModel> bestProducts = [
  ProductModel(
      image: "assets/images/Rectangle 29.png",
      title: "Modern Chair",
      description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
      category: "Chairs",
      price: 12500,
      rating: 4.8,
      isNew: true,
      isBestSeller: true
  ),

  ProductModel(
      image: "assets/images/Rectangle 29.png",
      title: "Wood Table",
      description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
      category: "Tables",
      price: 8000,
      rating: 4.5,
      isNew: true,
      isBestSeller: true
  ),
  ProductModel(
      image: "assets/images/Rectangle 29.png",
      title: "Modern Chair",
      description: "The simple and elegant shape makes it very suitable for those for you who like those of youwho wants a minimalist room",
      category: "Chairs",
      price: 12500,
      rating: 4.8,
      isNew: true,
      isBestSeller: false
  ),
];
