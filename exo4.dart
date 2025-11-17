class MotdepasseCourtException implements Exception {
  String message;
  MotdepasseCourtException(this.message);
  @override
  String toString() => "Erreur : $message";
  }
  void verifierMotdepasse(String mdp) {
  if (mdp.length < 6) {
    throw MotdepasseCourtException("Mot de passe trop court (min 6 caractères)");
  } else {
    print("Mot de passe accepté ✔️");
  }
}
void main() {
  String motdepasse = "123";

  try {
    verifierMotdepasse(motdepasse);
  } catch (e) {
    print(e);
  }
}

  