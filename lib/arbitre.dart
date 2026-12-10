import 'models.dart';

enum EtatPartie { enCours, victoire, nul }

class Arbitre {
  /// Les 8 lignes gagnantes, en positions de 1 à 9.
  static const List<List<int>> lignesGagnantes = [
    [1, 2, 3], [4, 5, 6], [7, 8, 9], // lignes
    [1, 4, 7], [2, 5, 8], [3, 6, 9], // colonnes
    [1, 5, 9], [3, 5, 7],            // diagonales
  ];

  /// Retourne les 3 positions de la ligne gagnante, ou null s'il n'y en a pas.
  List<int>? ligneGagnante(Plateau plateau) {
    final grille = plateau.grille;
    String symboleA(int position) =>
        grille[(position - 1) ~/ 3][(position - 1) % 3];

    for (final ligne in lignesGagnantes) {
      final a = symboleA(ligne[0]);
      if (a != Plateau.vide && a == symboleA(ligne[1]) && a == symboleA(ligne[2])) {
        return ligne;
      }
    }
    return null;
  }

  /// Vrai si ce symbole a aligné trois cases.
  bool aGagne(Plateau plateau, String symbole) {
    final ligne = ligneGagnante(plateau);
    if (ligne == null) return false;
    final grille = plateau.grille;
    final p = ligne[0];
    return grille[(p - 1) ~/ 3][(p - 1) % 3] == symbole;
  }

  /// Retourne le joueur gagnant parmi la liste donnée, ou null.
  Joueur? gagnant(Plateau plateau, List<Joueur> joueurs) {
    for (final joueur in joueurs) {
      if (aGagne(plateau, joueur.symbole)) return joueur;
    }
    return null;
  }

  bool estMatchNul(Plateau plateau) =>
      ligneGagnante(plateau) == null && plateau.estPlein();

  EtatPartie etat(Plateau plateau) {
    if (ligneGagnante(plateau) != null) return EtatPartie.victoire;
    if (plateau.estPlein()) return EtatPartie.nul;
    return EtatPartie.enCours;
  }
} 