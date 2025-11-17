import 'dart:io';

void main() {
  print("Entrez votre âge :");
  String? entree = stdin.readLineSync();
  try {
  int age = int.parse(entree!);
  print("Vous avez $age ans.");
  print("Format invalid : veullez entrer un nombre.");
  } finally {
    print("Fin d'opération");
  }
}
