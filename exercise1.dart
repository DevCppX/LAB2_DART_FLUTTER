double price({
  required double unit,
  required int quantity,
  double discount = 0,
}) {
  double total = unit * quantity;
  double finalPrice = total - (total * discount / 100);
  return finalPrice;
}

void main() {
  print("Premier achat :");
  print(price(unit: 1000, quantity: 2));
  
  print("Deuxieme achat :");
  print(price(unit: 500, quantity: 3));
  
  print("Troisieme achat :");
  print(price(unit: 2000, quantity: 1));
}