import 'package:flutter/material.dart';

// Page principale contenant l'AppBar avec la SearchBar
class SearchAppbarPage extends StatelessWidget {
  const SearchAppbarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Création de l'AppBar avec un widget SearchBar personnalisé
      appBar: AppBar(
        title:
            const SearchBar(), // Le titre de l'AppBar est un widget SearchBar
      ),
      body: const Center(
        child: Text(
            "App Bar with search bar"), // Corps de la page avec un texte centré
      ),
    );
  }
}

// Widget SearchBar qui sera utilisé comme titre de l'AppBar
class SearchBar extends StatefulWidget {
  const SearchBar({Key? key}) : super(key: key);

  @override
  State<SearchBar> createState() =>
      _SearchBarState(); // Crée l'état pour le SearchBar
}

class _SearchBarState extends State<SearchBar>
    with SingleTickerProviderStateMixin {
  bool _isActive =
      false; // État pour savoir si la barre de recherche est active ou non

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Affiche un texte lorsque la barre de recherche n'est pas active
        if (!_isActive)
          Text(
            "App bar with search",
            style: Theme.of(context).appBarTheme.titleTextStyle,
          ),
        Expanded(
          child: Align(
            alignment:
                Alignment.centerRight, // Aligne la barre de recherche à droite
            child: AnimatedSize(
              duration:
                  const Duration(milliseconds: 250), // Durée de l'animation
              child: _isActive
                  ? Container(
                      width:
                          double.infinity, // Prend toute la largeur disponible
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(4.0), // Coins arrondis
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText:
                              'Search for something', // Texte d'indication
                          prefixIcon: const Icon(
                              Icons.search), // Icône de recherche à gauche
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isActive =
                                    false; // Désactive la barre de recherche lorsqu'on clique sur l'icône de fermeture
                              });
                            },
                            icon: const Icon(Icons.close),
                          ),
                        ),
                      ),
                    )
                  : IconButton(
                      onPressed: () {
                        setState(() {
                          _isActive =
                              true; // Active la barre de recherche lorsqu'on clique sur l'icône de recherche
                        });
                      },
                      icon: const Icon(Icons.search),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
