String? findTown(String code) {
  Map<String, String> towns = {
    "001": "Yaoundé",
    "002": "Douala",
    "003": "Bafoussam",
    "004": "Garoua",
    "005": "Maroua",
  };

  return towns[code];
}

void main() {
  print("Recherche des villes :");

  print(findTown("001") ?? "Ville inconnue");
  print(findTown("002") ?? "Ville inconnue");
  print(findTown("003") ?? "Ville inconnue");
  print(findTown("010") ?? "Ville inconnue");
}