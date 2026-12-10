// Création de la classe Product
class Product {
  final String name;
  final double price;

  // Constructeur const
  const Product(this.name, this.price);

  // Getter
  String get productName => name;

  // Méthode describe()
  String describe() {
    return "Le produit $name coûte $price FCFA.";
  }

  // Fonction asynchrone
  Future<String> getMessage() async {
    await Future.delayed(const Duration(seconds: 1));

    return "Chargement du produit terminé !";
  }
}

// Fonction principale
Future<void> main() async {

  // Création d'un produit
  const product = Product("Ordinateur", 350000);

  // Affichage du getter
  print("Nom du produit : ${product.productName}");

  // Affichage de la méthode describe()
  print(product.describe());

  // Appel de la fonction asynchrone
  String message = await product.getMessage();

  print(message);
}