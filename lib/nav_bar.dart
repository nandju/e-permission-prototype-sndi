import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:test/account_page.dart';
import 'package:test/login_page.dart';
import 'package:test/signup_page.dart';
import 'package:test/team_page.dart';
import 'package:test/home_page.dart';
//import 'package:test/logout_page.dart';
import 'package:test/parametres_page.dart';
import 'package:test/permission_page.dart';
import 'package:test/politique_absences_page.dart';

const Color d_green = Color(0xFF00A651);

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text('Mr Gbambalé Oumar S.'),
            accountEmail:
                Text('gbambaléoumar@sndi.ci'), // Affichez l'email passé ici
            currentAccountPicture: CircleAvatar(
              child: ClipOval(
                child: Image.asset('images/gbambaléoumar.jpg'),
              ),
            ),
            decoration: const BoxDecoration(
                color: d_green,
                image: DecorationImage(
                    image: AssetImage(
                        'images/different-type-candies-bottom-green-background.jpg'),
                    fit: BoxFit.cover)),
          ),
          ListTile(
            leading: const Icon(
              Icons.account_circle,
              color: d_green,
            ),
            title: Text(
              "Mon Compte",
              style: GoogleFonts.poppins(color: d_green),
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => AccountPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.edit,
              color: d_green,
            ),
            title: Text(
              "Modifier mes informations",
              style: GoogleFonts.poppins(color: d_green),
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignUpPage()),
              );
            },
          ),
          Divider(height: 5),
          ListTile(
            leading: const Icon(
              Icons.dark_mode,
              color: d_green,
            ),
            title: Text(
              'Thème',
              style: GoogleFonts.poppins(color: d_green),
            ),
            onTap: () {
              //   Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(builder: (context) => PermissionPage()),
              //   );
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.language,
              color: d_green,
            ),
            title: Text(
              "Langue",
              style: GoogleFonts.poppins(color: d_green),
            ),
            onTap: () {
              //   Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(
              //         builder: (context) => PolitiqueAbsencesPage()),
              //   );
            },
          ),
          Divider(height: 5),
          ListTile(
            leading: const Icon(
              Icons.power_settings_new,
              color: d_green,
            ),
            title: Text(
              'Déconnexion',
              style: GoogleFonts.poppins(color: d_green),
            ),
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
          //      ListTile(
          //        leading: const Icon(
          //          Icons.logout,
          //          color: d_green,
          //        ),
          //        title: Text(
          //          'Déconnexion',
          //            style: GoogleFonts.poppins(color: d_green),
          //           ),
          //            onTap: () {
          //              Navigator.pushReplacement(
          //                context,
          //               MaterialPageRoute(builder: (context) => LogoutPage()),
          //             );
          //           },
          //         ),
        ],
      ),
    );
  }
}
