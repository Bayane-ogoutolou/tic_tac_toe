import 'models.dart';
import 'arbitre.dart';

// Exporte arbitre.dart pour que EtatPartie soit accessible dans interface_console.dart
export 'arbitre.dart';

/// Gère le déroulement d'une seule manche (plateau, tours, état).
class Jeu {
  final Joueur joueurX;
  final Joueur joueurO;
  final Plateau plateau = Plateau();
  final Arbitre arbitre = Arbitre();

  late Joueur _joueurCourant;

  Jeu(this.joueurX, this.joueurO, {Joueur? premierJoueur}) {
    _joueurCourant = premierJoueur ?? joueurX;
  }

  Joueur get joueurCourant => _joueurCourant;

  EtatPartie get etat => arbitre.etat(plateau);

  Joueur? get gagnant => arbitre.gagnant(plateau, [joueurX, joueurO]);

  bool jouerCoup(int position) {
    if (etat != EtatPartie.enCours) return false;
    if (!plateau.placer(position, _joueurCourant.symbole)) {
      return false;
    }

    // On change de tour uniquement si la partie continue
    if (etat == EtatPartie.enCours) {
      _joueurCourant = (_joueurCourant == joueurX) ? joueurO : joueurX;
    }
    return true;
  }
}

/// Gère l'ensemble des manches, les scores cumulés et l'historique.
class Session {
  late Joueur joueurX;
  late Joueur joueurO;
  late Jeu jeu;

  int nuls = 0;
  final List<String> historique = [];
  bool _xCommence = true;

  Session(String nomX, String nomO) {
    joueurX = Joueur(nomX, 'X');
    joueurO = Joueur(nomO, 'O');
    jeu = Jeu(joueurX, joueurO, premierJoueur: joueurX);
  }

  bool jouer(int position) {
    final coupValide = jeu.jouerCoup(position);
    if (!coupValide) return false;

    // Si le coup vient de terminer la manche, on met à jour les scores et l'historique
    if (jeu.etat == EtatPartie.victoire) {
      final vainqueur = jeu.gagnant!;
      vainqueur.incrementerScore();
      historique.add('Victoire de ${vainqueur.nom} (${vainqueur.symbole})');
    } else if (jeu.etat == EtatPartie.nul) {
      nuls++;
      historique.add('Match nul');
    }

    return true;
  }

  void partieSuivante() {
    // Alterne le joueur qui commence à chaque nouvelle manche
    _xCommence = !_xCommence;
    jeu = Jeu(
      joueurX,
      joueurO,
      premierJoueur: _xCommence ? joueurX : joueurO,
    );
  }

  void remettreAZero() {
    joueurX = Joueur(joueurX.nom, 'X');
    joueurO = Joueur(joueurO.nom, 'O');
    nuls = 0;
    historique.clear();
    _xCommence = true;
    jeu = Jeu(joueurX, joueurO, premierJoueur: joueurX);
  }

  /// Retourne le joueur en tête (avec son toString), une égalité, ou null si 0-0.
  Object? get meilleurScore {
    if (joueurX.score == 0 && joueurO.score == 0) return null;
    if (joueurX.score > joueurO.score) return joueurX;
    if (joueurO.score > joueurX.score) return joueurO;
    return 'Égalité (${joueurX.score} - ${joueurO.score})';
  }
}
