class Joueur {
  final String nom;
  final String symbole; // 'X' ou 'O'
  int score;

  Joueur(this.nom, this.symbole, {this.score = 0});

  void incrementerScore() => score++;

  @override
  String toString() => '$nom ($symbole) : $score';
}

class Plateau {
  static const String vide = ' ';

  // grille[ligne][colonne]
  final List<List<String>> grille =
      List.generate(3, (_) => List.filled(3, vide));

  /// Position de 1 à 9 (1 = haut gauche, 9 = bas droite).
  bool estValide(int position) {
    if (position < 1 || position > 9) return false;
    return grille[(position - 1) ~/ 3][(position - 1) % 3] == vide;
  }

  /// Place le symbole. Retourne false si la position est invalide ou occupée.
  bool placer(int position, String symbole) {
    if (!estValide(position)) return false;
    grille[(position - 1) ~/ 3][(position - 1) % 3] = symbole;
    return true;
  }

  bool estPlein() => grille.every((ligne) => ligne.every((c) => c != vide));

  void reinitialiser() {
    for (final ligne in grille) {
      ligne.fillRange(0, 3, vide);
    }
  }
}
