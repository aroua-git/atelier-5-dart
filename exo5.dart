import 'dart:io';
class NombreNegatifException implements Exception {
  String message;
  NombreNegatifException(this.message);

  @override
  String toString() => "Erreur : $message";
}
void verifierNombre(int n) {
  if (n < 0) {
    throw NombreNegatifException("Le nombre ne peut pas etre négatif !");
  } else {
    print("Carré du nombre = ${n * n}");
  }
}    
void main() {
  print("Entrez un nombre :");
  String? entree = stdin.readLineSync();
  try {
    int n = int.parse(entree!);
    verifierNombre(n);
      } on FormatException {
    print("Erreur : veuillez entrer un nombre valide.");
  } catch (e) {
    print(e);
  } finally {
    print("Fin du programme.");
  }
}
