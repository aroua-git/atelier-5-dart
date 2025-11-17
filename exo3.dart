void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Mot de passe trop court !");
  }
}
void main () {
  String motdepasse = "123";
  try {
    verifierMotdepasse(motdepasse);
    print("Mot de passe accepté ✔️");
   } catch (e) {
    print("Erreur : $e");
  }
}
 