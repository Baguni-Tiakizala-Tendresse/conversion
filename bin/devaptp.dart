import 'dart:io';

// Arabe → Romain
String arabeRomain(int nombre) {
  Map<int, String> correspondances = {
    1000: "M",
    900: "CM",
    500: "D",
    400: "CD",
    100: "C",
    90: "XC",
    50: "L",
    40: "XL",
    10: "X",
    9: "IX",
    5: "V",
    4: "IV",
    1: "I"
  };

  String resultat = "";

  correspondances.forEach((valeur, romain) {
    while (nombre >= valeur) {
      resultat += romain;
      nombre -= valeur;
    }
  });

  return resultat;
}

// Romain → Arabe
int romainArabe(String romain) {
  Map<String, int> valeurs = {
    "M": 1000,
    "D": 500,
    "C": 100,
    "L": 50,
    "X": 10,
    "V": 5,
    "I": 1
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeurActuelle = valeurs[romain[i]] ?? 0;
    int valeurSuivante = 0;

    if (i + 1 < romain.length) {
      valeurSuivante = valeurs[romain[i + 1]] ?? 0;
    }

    if (valeurActuelle < valeurSuivante) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
  }

  return total;
}

void main() {
  while (true) {

    // Nombre arabe
    print("Entrez un nombre arabe (ou lettre pour quitter) :");
    String? saisieArabe = stdin.readLineSync();

    if (saisieArabe == null || int.tryParse(saisieArabe) == null) {
      print("Programme arrêté.");
      break;
    }

    int nombreArabe = int.parse(saisieArabe);
    print("En romain : ${arabeRomain(nombreArabe)}\n");


    //  Nombre romain
    print("Entrez un nombre romain (ou lettre pour quitter) :");
    String? saisieRomain = stdin.readLineSync();

    if (saisieRomain == null || saisieRomain.isEmpty) {
      print("Programme arrêté.");
      break;
    }

    print("En arabe : ${romainArabe(saisieRomain.toUpperCase())}\n");
  }
}
