void main() {

  // 1. Création d'une liste de cinq prix
  List<double> prices = [200, 500, 800, 1000, 1500];

  print("Liste des prix :");
  print(prices);

  // 2. Sélectionner les prix supérieurs à 500
  var expensivePrices = prices.where((price) => price > 500);

  print("\nPrix supérieurs à 500 :");
  print(expensivePrices.toList());

  // 3. Augmenter tous les prix de 10 %
  var increasedPrices = prices.map((price) => price * 1.10);

  print("\nPrix augmentés de 10 % :");
  print(increasedPrices.toList());

  // 4. Calculer le total avec fold
  double total = prices.fold(
    0,
    (sum, price) => sum + price,
  );

  print("\nTotal des prix :");
  print(total);
}