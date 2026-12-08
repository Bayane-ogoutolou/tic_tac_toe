import 'dart:io';
import 'models.dart';
import 'jeu.dart';

class InterfaceConsole {
  late Session session;

  void lancer() {
    _afficherTitre();
    final nomX = _lireTexte('Nom du joueur X', 'Joueur 1');
    final nomO = _lireTexte('Nom du joueur O', 'Joueur 2');
    session = Session(nomX, nomO);
    _menuPrincipal();
  }

  // ---------- Menu ----------

  void _menuPrincipal() {
    while (true) {
      print('\n=== MENU ===');
      print('1. Nouvelle partie');
      print('2. Scores');
      print('3. Historique');
      print('4. Remettre les scores à zéro');
      print('0. Quitter');

      switch (_lireEntier('Votre choix', 0, 4)) {
        case 1:
          _jouerPartie();
        case 2:
          _afficherScores();
        case 3:
          _afficherHistorique();
        case 4:
          session.remettreAZero();
          print('Scores remis à zéro.');
        case 0:
          print('À bientôt !');
          return;
      }
    }
  }

  // ---------- Une partie ----------

  void _jouerPartie() {
    while (true) {
      final jeu = session.jeu;

      while (jeu.etat == EtatPartie.enCours) {
        _afficherPlateau();
        final joueur = jeu.joueurCourant;
        print('Tour de ${joueur.nom} (${joueur.symbole})');

        // La méthode placer() de votre Plateau attend une position de 1 à 9
        final choix = _lireEntier('Case (1-9)', 1, 9);
        if (!session.jouer(choix)) {
          print('⚠ Case déjà occupée, réessayez.');
        }
      }

      _afficherPlateau();
      _afficherResultat();

      final suite = _lireTexte('Partie suivante ? (o/n)', 'o').toLowerCase();
      if (suite != 'o' && suite != 'oui') return;
      session.partieSuivante();
    }
  }

  // ---------- Affichage ----------

  void _afficherPlateau() {
    final grille = session.jeu.plateau.grille;

    String cellule(int position) {
      final valeur = grille[(position - 1) ~/ 3][(position - 1) % 3];
      return valeur == Plateau.vide ? '$position' : valeur;
    }

    print('');
    print(' ${cellule(1)} | ${cellule(2)} | ${cellule(3)} ');
    print('---+---+---');
    print(' ${cellule(4)} | ${cellule(5)} | ${cellule(6)} ');
    print('---+---+---');
    print(' ${cellule(7)} | ${cellule(8)} | ${cellule(9)} ');
    print('');
  }

  void _afficherResultat() {
    final jeu = session.jeu;
    if (jeu.etat == EtatPartie.victoire) {
      // Utilise le toString() ou les propriétés de la classe Joueur
      print('🏆 Victoire de ${jeu.gagnant!.nom} (${jeu.gagnant!.symbole}) !');
    } else {
      print('🤝 Match nul.');
    }
  }

  void _afficherScores() {
    print('\n--- SCORES ---');
    // Utilise directement @override toString() de Joueur : "$nom ($symbole) : $_score"
    print(session.joueurX);
    print(session.joueurO);
    print('Matchs nuls : ${session.nuls}');
    print('Meilleur score : ${session.meilleurScore ?? "aucun pour l\'instant"}');
  }

  void _afficherHistorique() {
    print('\n--- HISTORIQUE ---');
    final h = session.historique;
    if (h.isEmpty) {
      print('Aucune partie jouée.');
      return;
    }
    for (var i = 0; i < h.length; i++) {
      print('Partie ${i + 1} : ${h[i]}');
    }
  }

  void _afficherTitre() {
    print('=====================');
    print('     TIC TAC TOE     ');
    print('=====================');
  }

  // ---------- Saisie sécurisée ----------

  String _lireTexte(String question, String parDefaut) {
    stdout.write('$question [$parDefaut] : ');
    final saisie = stdin.readLineSync()?.trim() ?? '';
    return saisie.isEmpty ? parDefaut : saisie;
  }

  int _lireEntier(String question, int min, int max) {
    while (true) {
      stdout.write('$question : ');
      final saisie = stdin.readLineSync();
      if (saisie == null) exit(0); // fin du flux (Ctrl+Z / Ctrl+D)
      final n = int.tryParse(saisie.trim());
      if (n != null && n >= min && n <= max) return n;
      print('⚠ Entrez un nombre entre $min et $max.');
    }
  }
}
