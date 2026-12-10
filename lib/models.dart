class Joueur {
  final String nom;
  final String symbole; // 'X' ou 'O'
  int _score;

  Joueur(this.nom, this.symbole, {int score = 0}) : _score = score;

  int get score => _score;

  void incrementerScore() => _score++;

  @override
  String toString() => '$nom ($symbole) : $_score';
}

class Plateau {
  static const String vide = ' ';

  // grille[ligne][colonne]
  final List<List<String>> _grille =
      List.generate(3, (_) => List.filled(3, vide));

  /// Lecture seule : les autres peuvent lire la grille, pas la modifier.
  List<List<String>> get grille =>
      _grille.map((ligne) => List<String>.unmodifiable(ligne)).toList();

  /// Position de 1 à 9 (1 = haut gauche, 9 = bas droite).
  bool estValide(int position) {
    if (position < 1 || position > 9) return false;
    return _grille[(position - 1) ~/ 3][(position - 1) % 3] == vide;
  }

  /// Place le symbole. Retourne false si la position est invalide ou occupée.
  bool placer(int position, String symbole) {
    if (!estValide(position)) return false;
    _grille[(position - 1) ~/ 3][(position - 1) % 3] = symbole;
    return true;
  }

  bool estPlein() => _grille.every((ligne) => ligne.every((c) => c != vide));

  void reinitialiser() {
    for (final ligne in _grille) {
      ligne.fillRange(0, 3, vide);
    }
  }
}