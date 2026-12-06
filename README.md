# Tic-Tac-Toe (Dart Pur & POO)

Jeu de Tic-Tac-Toe (Morpion) en console pour 2 joueurs, développé en **Dart pur** selon les principes de la **Programmation Orientée Objet (POO)** (sans Flutter).

## Objectifs de l'exercice
- Gérer une partie de Tic-Tac-Toe à 2 joueurs (`X` et `O`) dans le terminal.
- Enchaîner plusieurs manches avec suivi des scores cumulés.
- Identifier et afficher le **grand gagnant** (meilleur score) à la fin de la session.

## Architecture et Répartition des tâches (Équipe de 4)

| Membre | Branche Git | Fichier(s) | Responsabilité |
| :--- | :--- | :--- | :--- |

| **Personne 1** | `feat/models` | `lib/models.dart` | Classes `Joueur` (nom, symbole, score) et `Plateau` (grille 3x3, placement, vérification). |

| **Personne 2** | `feat/arbitre` | `lib/arbitre.dart` | Classe `Arbitre` (vérification victoire, match nul, calcul du grand gagnant). |

| **Personne 3** | `feat/ui` | `lib/interface_console.dart` | Classe `InterfaceConsole` (affichage grille/scores, saisie clavier sécurisée). |

| **Personne 4** | `feat/jeu` | `lib/jeu.dart` & `bin/main.dart` | Classe `Jeu` (boucle des manches, alternance des tours, assemblage final). |

## Lancement du projet

1. Installer les dépendances de base :
   ```bash
   dart pub get
   ```
2. Lancer le jeu :
   ```bash
   dart run
   ```
'@


## Comment chacun récupère le projet:
1. Telecharger leprojet
   
    git clone https://github.com/Bayane-ogoutolou/tic_tac_toe.git
   
2. Créer sa propre branche de travail :

    • Personne 1 : git checkout -b feat/models
    • Personne 2 : git checkout -b feat/arbitre
    • Personne 3 : git checkout -b feat/ui
    • Personne 4 : git checkout -b feat/jeu

3. Envoyer son travail sur GitHub :

    git add .
    git commit -m "Travail termine sur ma partie"
    git push -u origin nom-de-sa-branche


'@


## Carte des dépendances:
   
| Membre | Fichier | Dépend de... | Pourquoi ? |
| :--- | :--- | :--- | :--- |
| **Personne 1** | `models.dart` | **Personne** | Elle crée les briques de base (`Joueur` et `Plateau`). |
| **Personne 2** | `arbitre.dart` | **Personne 1** | Elle importe `models.dart` pour inspecter la `grille` du `Plateau` et comparer les `score` des `Joueur`. |
| **Personne 3** | `interface_console.dart` | **Personne 1** | Elle importe `models.dart` pour afficher le `Plateau` et manipuler les objets `Joueur`. |
| **Personne 4** | `jeu.dart` + `main.dart` | **Personnes 1, 2 et 3** | Elle importe tous les fichiers pour assembler le jeu complet. |

   


























