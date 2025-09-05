import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/home_page.dart';
import 'package:test/calendar_page.dart';

const Color d_green = Color(0xFF00A651);
const Color d_green2 = Color.fromARGB(255, 20, 97, 57);

class PolitiqueAbsencesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SearchSection(),
            HotelSection(),
          ],
        ),
      ),
    );
  }
}

// Déclaration de la classe MyAppBar qui hérite de StatelessWidget et implémente PreferredSizeWidget
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  // Définition de la taille préférée de l'AppBar, ici 50 pixels de hauteur
  Size get preferredSize => new Size.fromHeight(50);

  // Surcharge de la méthode build pour construire le widget
  @override
  Widget build(BuildContext context) {
    // Retourne un widget AppBar avec les propriétés personnalisées
    return AppBar(
      // Bouton de retour (leading) placé à gauche de l'AppBar
      leading: IconButton(
        icon: Icon(
          Icons
              .arrow_back, // Icône en forme de flèche pour retourner en arrière
          color: d_green, // Couleur grise pour l'icône
          size: 20, // Taille de l'icône définie à 20
        ),
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      HomePage())); //pour retourner au home page
        }, // L'action de ce bouton est désactivée pour le moment
      ),
      centerTitle: true, // Centre le titre de l'AppBar
      title: Text(
        "Politiques d'Abscences", // Texte affiché dans le titre de l'AppBar
        style: GoogleFonts.poppins(
          // Style de texte utilisant la police Nunito
          color: d_green, // Couleur du texte en noir
          fontSize: 25, // Taille du texte définie à 22
          fontWeight: FontWeight.w700, // Épaisseur du texte définie en gras
        ),
      ),
      // Liste des widgets placés à droite de l'AppBar (actions)

      backgroundColor: Colors.white
          .withOpacity(0), // Couleur de fond de l'AppBar définie en blanc
    );
  }
}

// Déclaration de la classe SearchSection qui hérite de StatelessWidget
class SearchSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Retourne un widget Container qui constitue la section de recherche
    return Container(
      color: Colors.grey[200], // Couleur de fond gris clair
      padding: EdgeInsets.fromLTRB(
          10, 25, 10, 10), // Marges intérieures du container
      child: Column(
        // Colonne contenant tous les widgets enfants
        children: [
          // Première ligne contenant la barre de recherche et le bouton de recherche
          Row(
            children: [
              // Un champ texte (TextField) qui occupe toute la largeur disponible
              Expanded(
                child: Container(
                  padding:
                      EdgeInsets.only(left: 5), // Marge intérieure à gauche
                  decoration: BoxDecoration(
                    color: Colors.white, // Couleur de fond blanche
                    borderRadius: BorderRadius.circular(30), // Bords arrondis
                    boxShadow: [
                      // Ombre pour donner un effet de relief
                      BoxShadow(
                        color: Colors.grey.shade300, // Couleur de l'ombre
                        blurRadius: 4, // Rayon de flou pour l'ombre
                        offset: Offset(0, 3), // Décalage de l'ombre
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Permission', // Texte indicatif dans le champ
                      contentPadding:
                          EdgeInsets.all(10), // Marge intérieure du texte
                      border: InputBorder.none, // Pas de bordure pour le champ
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10), // Espacement entre les éléments
              // Bouton de recherche à droite du champ texte
              Container(
                height: 50, // Hauteur du bouton
                width: 50, // Largeur du bouton
                decoration: BoxDecoration(
                  // Ombre pour le bouton
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300, // Couleur de l'ombre
                      blurRadius: 4, // Rayon de flou pour l'ombre
                      offset: Offset(0, 4), // Décalage de l'ombre
                    ),
                  ],
                  borderRadius: BorderRadius.all(
                    Radius.circular(25), // Bords arrondis du bouton
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    // Action lorsqu'on appuie sur le bouton
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          // Redirection vers la page CalendarPage
                          return CalendarPage();
                        },
                      ),
                    );
                  },
                  // Icône de recherche sur le bouton
                  child: Icon(
                    Icons.search,
                    color: Colors.white, // Couleur blanche pour l'icône
                    size: 26, // Taille de l'icône
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(10), // Marge intérieure du bouton
                    shape: CircleBorder(), // Forme circulaire du bouton
                    shadowColor: Colors.white, // Couleur de l'ombre
                    backgroundColor: d_green, // Couleur de fond du bouton
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

// Déclaration de la classe HotelSection qui hérite de StatelessWidget
class HotelSection extends StatelessWidget {
  // Liste de données représentant des hôtels, chaque hôtel étant un Map avec plusieurs propriétés
  final List hotelList = [
    {
      'title': 'Déménagements', // Titre de la permission
      'place':
          "Permission accordée aux employés pour leur permettre de déménager d'une ville ou d'une région à une autre. Elle peut inclure du temps libre pour organiser et effectuer le déménagement ainsi que pour s’installer dans le nouveau logement.", // type de durée de permission
      'picture':
          'images/déménagements.jpg', // Chemin de l'image représentant l'hôtel
      'price': '1', // Nombre de jour
    },
    {
      'title': 'Décès', // Titre de la permission
      'place':
          "Permission accordée en cas de décès d'un proche, permettant à l'employé de prendre des congés pour faire face au deuil, assister aux funérailles, et s'occuper des démarches administratives associées.", // type de durée de permission
      'picture': 'images/décès.jpg', // Chemin de l'image représentant l'hôtel
      'price': '5', // Nombre de jour
    },
    {
      'title': 'Mariages', // Titre de la permission
      'place':
          "Congé accordé aux employés qui se marient, leur offrant du temps libre pour célébrer l'événement, préparer la cérémonie et profiter de leur lune de miel.", // type de durée de permission
      'picture':
          'images/mariages.jpg', // Chemin de l'image représentant l'hôtel
      'price': '4', // Nombre de jour
    },
    {
      'title': 'Nouveau née', // Titre de la permission
      'place':
          "Congé parental ou de maternité accordé lors de la naissance d'un enfant, permettant aux parents de s'occuper du nouveau-né, de se reposer, et de gérer les nouvelles responsabilités familiales.", // type de durée de permission
      'picture':
          'images/nouveau née.jpg', // Chemin de l'image représentant l'hôtel
      'price': '2', // Nombre de jour
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Retourne un Container qui constitue la section affichant les hôtels
    return Container(
      padding: EdgeInsets.all(10), // Marge intérieure autour du contenu
      color: Colors.white, // Couleur de fond blanche pour le Container
      child: Column(
        // Colonne contenant tous les widgets enfants
        children: [
          // Container pour l'en-tête de la section avec le nombre d'hôtels trouvés et un bouton pour les filtres
          Container(
            height: 50, // Hauteur de l'en-tête
            child: Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // Espacement entre les éléments à gauche et à droite
              children: [
                // Texte affichant le nombre de Permission trouvés
                Text(
                  'Nombre de Permission ',
                  style: GoogleFonts.nunito(
                    color: Colors.black, // Couleur du texte en noir
                    fontSize: 15, // Taille du texte
                  ),
                ),
                // Ligne contenant le texte "Filters" et une icône de filtre
              ],
            ),
          ),
          // Colonne contenant la liste des hôtels, chaque hôtel étant représenté par un widget HotelCard
          Column(
            // Parcourt la liste des hôtels et crée un widget HotelCard pour chacun d'eux
            children: hotelList.map((hotel) {
              return HotelCard(
                  hotel); // Retourne un HotelCard avec les données de l'hôtel
            }).toList(), // Convertit l'itérable en liste de widgets
          ),
        ],
      ),
    );
  }
}

class HotelCard extends StatefulWidget {
  final Map hotelData;

  HotelCard(this.hotelData);

  @override
  _HotelCardState createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 4,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
              image: DecorationImage(
                image: AssetImage(widget.hotelData['picture']),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 5,
                  right: -15,
                  child: MaterialButton(
                    color: Colors.white,
                    shape: CircleBorder(),
                    onPressed: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Icon(
                      isExpanded ? Icons.remove : Icons.add,
                      color: d_green,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.hotelData['title'],
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Nbre de Jour : ' + widget.hotelData['price'],
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              isExpanded
                  ? widget.hotelData['place']
                  : widget.hotelData['place'].substring(0, 50) + '...',
              style: GoogleFonts.nunito(
                fontSize: 14,
                color: Colors.grey[500],
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
