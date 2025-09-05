import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart'; // Import pour les icônes Ionicons
import 'package:test/home_page.dart';
import 'package:test/login_page.dart'; // Import de la page d'accueil

const Color d_green =
    Color(0xFF00A651); // Définition de la couleur verte personnalisée

// Classe principale représentant la page des paramètres
class ParametresPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar personnalisé avec un bouton de retour
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons
                .arrow_back, // Icône en forme de flèche pour retourner en arrière
            color: d_green, // Couleur verte pour l'icône
            size: 20, // Taille de l'icône définie à 20
          ),
          onPressed: () {
            // Navigation vers la page d'accueil lorsqu'on appuie sur le bouton
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
        ),
        elevation: 0,
        backgroundColor: Colors.white.withOpacity(0), // AppBar transparent
        title: Text(
          "Paramètres", // Titre de l'AppBar
          style: GoogleFonts.poppins(
            color: d_green,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        // Utilisation de SafeArea pour éviter les chevauchements avec le haut de l'écran
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40), // Espacement vertical

              // Tile de réglage pour le compte
              SettingsTile(
                color: d_green,
                icon: Ionicons.person_circle_outline,
                title: "Compte",
                onTap: () {
                  // Action à effectuer lorsque l'utilisateur appuie sur cette option
                },
              ),
              const SizedBox(height: 10), // Espacement vertical

              // Tile de réglage pour l'édition des informations
              SettingsTile(
                color: d_green,
                icon: Ionicons.pencil_outline,
                title: "Modifier mes informations",
                onTap: () {
                  // Action à effectuer lorsque l'utilisateur appuie sur cette option
                },
              ),
              const SizedBox(height: 40), // Espacement vertical

              // Tile de réglage pour le thème
              SettingsTile(
                color: d_green,
                icon: Ionicons.moon_outline,
                title: "Thème",
                onTap: () {
                  // Action à effectuer lorsque l'utilisateur appuie sur cette option
                },
              ),
              const SizedBox(height: 10), // Espacement vertical

              // Tile de réglage pour la langue
              SettingsTile(
                color: d_green,
                icon: Ionicons.language_outline,
                title: "Langue",
                onTap: () {
                  // Action à effectuer lorsque l'utilisateur appuie sur cette option
                },
              ),
              const SizedBox(height: 40), // Espacement vertical

              // Tile de réglage pour la déconnexion avec une demande de confirmation
              SettingsTile(
                color: d_green,
                icon: Ionicons.log_out_outline,
                title: "Déconnexion",
                onTap: () {
                  // Affichage d'une boîte de dialogue pour confirmer la déconnexion
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text("Déconnexion"),
                        content: const Text(
                            "Êtes-vous sûr de vouloir vous déconnecter ?"),
                        actions: <Widget>[
                          TextButton(
                            child: const Text("Non"),
                            onPressed: () {
                              // Fermer la boîte de dialogue si l'utilisateur choisit "Non"
                              Navigator.of(context).pop();
                            },
                          ),
                          TextButton(
                            child: const Text("Oui"),
                            onPressed: () {
                              Navigator.of(context)
                                  .pop(); // Ferme la boîte de dialogue
                              // Ajoutez ici la logique de déconnexion si nécessaire

                              // Remplace la page actuelle par la page de connexion ou une autre page
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        LoginPage()), // Remplacez `LoginPage` par la page de votre choix
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget réutilisable pour chaque option de paramètre
class SettingsTile extends StatelessWidget {
  final Color color; // Couleur de fond du conteneur d'icône
  final IconData icon; // Icône à afficher dans le conteneur
  final String title; // Titre de l'option
  final VoidCallback
      onTap; // Action à effectuer lorsque l'utilisateur appuie sur l'option

  const SettingsTile({
    Key? key,
    required this.color,
    required this.icon,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15), // Coins arrondis
            color: color, // Couleur de fond du conteneur
          ),
          child: Icon(
            icon, // Icône à afficher
            color: Colors.white, // Couleur de l'icône
          ),
        ),
        const SizedBox(width: 10), // Espacement horizontal
        Text(
          title, // Titre de l'option
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(), // Crée un espacement flexible entre le texte et l'icône de la flèche
        InkWell(
          onTap: onTap, // Action à exécuter lorsqu'on appuie sur le conteneur
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors
                  .grey.shade200, // Couleur de fond du conteneur de la flèche
              borderRadius: BorderRadius.circular(15), // Coins arrondis
            ),
            child:
                const Icon(Ionicons.chevron_forward_outline), // Icône de flèche
          ),
        )
      ],
    );
  }
}
